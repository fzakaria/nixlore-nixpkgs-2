From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam-fhsenv: don't unshare pid
Date: Sun, 17 Jan 2021 00:40:10 +0000
Message-ID: <109466.c761705895@nixpkgs.nixlore.dev>
In-Reply-To: <109466@nixpkgs.nixlore.dev>
References: <109466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109466#issuecomment-761705895
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My assumption is that using a new user space is breaking file IO, but would need to run an `strace` to know for sure

```
$ ./result/bin/bwrap --help
...
    --unshare-user               Create new user namespace (may be automatically implied if not setuid)
    --unshare-user-try           Create new user namespace if possible else continue by skipping it
    --unshare-ipc                Create new ipc namespace
    --unshare-pid                Create new pid namespace
    --unshare-net                Create new network namespace
    --unshare-uts                Create new uts namespace
    --unshare-cgroup             Create new cgroup namespace
```
