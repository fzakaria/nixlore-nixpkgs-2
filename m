From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 28 Jan 2022 22:34:53 +0000
Message-ID: <122420.c1024707950@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1024707950
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure where to put this, but regarding performance and future once we have the 9p work in:

It seems the only VM with shared FS that solved the latency and has great file system performance has been Parallels. It seems they use a shared memory region between guest and host. (Mac has ram disks btw.)

QEMU has `pmem` and `dax`, but it's not clear to me if that works on Mac Silicon (aarch64).

But maybe this can be a gradual build up:

stat cache in process => stat cache in guest SHM => stat cache in host SHM (shared with guest)

That way the architecture does never need to change, it's always just lockless memory access.

The biggest problem is that `node_modules` and co is HUGE - which is a problem both for notify itself / inotify forwarder / fs_events_to_vm / etc.

But there is a nice solution!

### Architecture

So here is my proposal for an Architecture:

- What is needed is a super-fast stat cache
- What is needed is a scalable notify

And all of that is best done with a simple SHM region that is accessed lockless.

The trick is that we don't need to be correct. Who cares if we expire N files from the stat cache (and need to check the host) instead of just one as long as when on the host nothing changes?

And that means we can use an advanced form of "cache tags" or "cache cookies" (also used inside fs_cache in the kernel).

You just map every filename via a fast hash to 1 of 256 buckets:

Let's say:

```
docroot/index.php => '12'.
composer.json => '5',
composer.lock => '7',
docroot/sites/all/modules/contrib/test/test.module => '5',
```

So now we have a table of when it was last changed (just a timestamp can be the mtime).

Whenever a file is invalidated on the host, then a message is send that '5' was invalidated and is written into shared memory on the guest.

The stat cache can then check when a file is hashed to '5' is stat()'ed, if the timestamp still is correct and else invalidate it's cache entry.

It means that way more entries are expired than necessary, but that is not a problem.

A similar approach can be used for notify events IF sending filenames feels too much (probably fs_events_to_vm and Co are fine to use)  - but in this case the guest would need a whole map of existing files so that it could get from '5' to the files affected and then invalidate those IF and only if they have changed it's mtime.

I presume this simple stat cache would solve most performance problems for most use cases already.

But even full fscache (supported by p9 for read-only file systems) would in theory be feasible to use with this model, because every file could be hashed to it's set of cookies and then it's more a matter of getting the invalidation events into the kernel.

I don't know enough about the fs_cache in the kernel, but starting with a simple in-memory stat cache is probably the simplest and then can extend from there.

### Summary

- stat() is the most often problematic system call for web applications
- Using a hash table of fixed, but configurable size an easy (but incorrect) cache invalidation mechanism can be created
- In theory this mechanism can work purely via SHM
- In theory this can work for all files
