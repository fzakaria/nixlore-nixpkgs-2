From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Tue, 15 Nov 2022 20:42:27 +0000
Message-ID: <197254.c1315839352@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1315839352
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am a bit surprised by the lack of consideration there..
> 
> I'm not, fstab is _ancient_. It first appeared in 4.0BSD AFAICT which is from [1980](https://gunkies.org/wiki/4BSD).
> 
> > For reference, [here](https://github.com/util-linux/util-linux/blob/441f9b9303d015f1777aec7168807d58feacca31/lib/mangle.c#L60) is the code in `util-linux` that parses fstab. It actually translates all `\[...]` sequences where `[..]` is three octal values.
> 
> We don't only have util-linux but also whatever minimal `mount` we have in initrd. Not sure whether that's from toybox, busybox or whatever but nothing that's linked against glibc I think.
> 
> I won't be pursuing escaping escape sequences or other extremely odd file names (newlines?) in this PR. I only care about file names you might actually find in a real system like spaces and mayybe tabs. We don't escape those in our runtime fstab either; I reused that escaping function. Feel free to do that in a follow-up though @xaverdh.

We use `busybox` in the [initrd](https://github.com/oxij/nixpkgs/blob/456f97f2e699511f4ff7a81b4e4b61cc66e62863/nixos/modules/system/boot/stage-1.nix#L104), which also allows escaping `\` (c.f. https://git.busybox.net/busybox/tree/util-linux/mount.c#n2398 where it calls `getmntent`, and I think our `busybox` is linked against glibc unless I misread the code?).
But I agree, that can be left to a follow up pr.
