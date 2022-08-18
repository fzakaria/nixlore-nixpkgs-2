From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: Add dependencies for the Avalonia UI
Date: Thu, 18 Aug 2022 19:06:12 +0000
Message-ID: <187070.c1219844283@nixpkgs.nixlore.dev>
In-Reply-To: <187070@nixpkgs.nixlore.dev>
References: <187070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187070#issuecomment-1219844283
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed one potential problem with the avalonia UI:
```
00:00:00.024 |W| Application GetActualScaleFactor: Couldn't determine monitor DPI: Unrecognised XDG_SESSION_TYPE: tty
00:00:00.024 |W| Application GetActualScaleFactor: Couldn't determine monitor DPI: Unrecognised XDG_SESSION_TYPE: tty
```
If i recall correctly `tty` just refers to X11, kind of odd thats unknown. Launching it with `XDG_SESSION_TYPE=x11 ./results/ryujinx/bin/Ryujinx.Ava` makes the UI very unresponsive, although no warnings get logged.

DPI seemed fine anyways, I think its safe to ignore. Just thought I'd report it here.
