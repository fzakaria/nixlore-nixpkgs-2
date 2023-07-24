From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Mon, 24 Jul 2023 03:05:05 +0000
Message-ID: <245089.c1647130292@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1647130292
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I think I may have diagnosed this issue, although I could be wrong because I'm a bit out of my depth here.

You said that `initrd-cleanup.service` does `systemctl --no-block isolate initrd-switch-root.target`, which I believe to be true according to the contents of my initrd.

The `systemctl isolate` command does the following according to systemctl's man page:
```
      isolate UNIT
           Start the unit specified on the command line and its dependencies and stop all others, unless they have IgnoreOnIsolate=yes
```

Now I have two questions:
1. Does `systemctl isolate` stop mount units as well?
2. And if so, does the `sysroot.mount` unit contain the `IgnoreOnIsolate=yes` config option?

The answer to the second question seems to be no, because only journald-related units have `IgnoreOnIsolate=yes`.

My answer to the first question seems to be "I think so?", because my initrd has no file that appears to be explicitly unmounting `/sysroot/run`, nor does it have any unit which mentions `sysroot-run.mount`, and yet `/sysroot/run` is getting unmounted just after `initrd-cleanup.service` starts.

In summary, `initrd-cleanup.service` runs the `systemctl isolate` command, which in turn seems to be stopping the `sysroot.mount` unit (but only sometimes, for some reason), because nothing seems to prevent it from doing so?
