From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Mon, 24 Jul 2023 03:31:11 +0000
Message-ID: <245089.c1647145766@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1647145766
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  In summary, `initrd-cleanup.service` runs the `systemctl isolate` command, which in turn seems to be stopping the `sysroot.mount` unit (but only sometimes, for some reason), because nothing seems to prevent it from doing so?

Actually, there may be something that should be preventing it from being unmounted.

So, the full command is `systemctl --no-block isolate initrd-switch-root.target` and `initrd-switch-root.target` seems to have a `Want=initrd-root-fs.target` as a dependency.

The `initrd-root-fs.target` unit does not seem to depend on `sysroot.mount` unit explicitly, but the `systemd.special` man page says the following:

```
      initrd-root-fs.target
           systemd-fstab-generator(3) automatically adds dependencies of type Before= to the sysroot.mount unit, which is generated from the kernel command line's root=
           setting (or equivalent).
```

So now there are 2 additional questions:
1. Does the `systemctl isolate` command consider a `Before=` option to be a dependency that shouldn't be stopped?
2. Is `systemd-fstab-generator` correctly generating this dependency?

Regarding the second question, my kernel command line does not have a `root=` parameter, so perhaps this is the issue?
