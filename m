From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Sat, 31 Dec 2022 15:16:13 +0000
Message-ID: <208037.c1368240321@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1368240321
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It should probably be considered (and documented as) a potentially breaking change
>
> What use cases would it break?

For example, I (and I know of quite a number of other people who say to do the same) clear my temporary filesystems, including `/`, by rolling back a ZFS dataset when booting. I do it like this:
```nix
boot.initrd.postDeviceCommands = lib.mkAfter ''
    ( zfs list -H -o name -t snapshot -r ${cfg.temp.zfs.dataset} | grep '@empty$' | xargs -n1 --no-run-if-empty zfs rollback -r )
'';
```
At best, that line would become no-op. Shouldn't completely make my boot fail, but it would not behave as expected (I should probably make if fail loudly).

Generally, any `boot.initrd.postDeviceCommands = lib.mkAfter` that expect to be able to do ZFS things would break.

---

> How would this work?

Excellent question! I have never worked with NixOS tests either. After looking at examples and documentation a bit, they generally look quite well designed and intuitive to me, but I am still unclear on how one best does a customized installation. SO I decided to just work with my installer framework first and worry about integration into NixOS test later. But ...

> is something that happens only rarely, even when the conditions that trigger it are met

It appears you are right about that: I got it to create a permanent corruption **once**, but even using the exact same script to repeat the installation and triggering actions in the running VM, I couldn't repeat it.
I guess I have proven to myself that this issue is real (at least in my setup [^1]), but there is little point in "exporting" my test, if it is not reproducible (and I don't know how much more time I want to spend on fiddling around with this).

Guess no tests (or someone will have to spend more time on finding a good test case).

[^1]: I have to note here that I not only import the pool before resuming, but also do the rollback above. My test writes a big file to `/tmp`, then adds a mirror to the root pool, hibernates while it is resilvering, _does the rollback in the initrd_ [^2] (of the dataset that holds `/tmp`), resumes, and then in most cases, the resilvering happily resumes. Sometimes there is a corruption that `zfs scrub`/`clear` fixes, sometimes not. Only once I got the permanent corruption. And: **the file in `/tmp` is still there, even though the dataset was rolled back!**

[^2]: In the current boot stage 1 scrip, `boot.initrd.postDeviceCommands = lib.mkAfter` is the one and only insertion point to do stuff with ZFS before mounting `/`. So doing the rollback kind of has to be inserted here, before resuming (but that really isn't good).
