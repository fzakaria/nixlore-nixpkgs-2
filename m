From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 23:40:41 +0000
Message-ID: <100655.c765752373@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765752373
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> flight simulator 2020 doesn't work with versions of proton older than 5.13, unfortunately. i believe the flatpak version of proton 5.13 does not use pressure-vessel at all, which might contribute to the differences...

So, I found a post from a person on ProtonDB: <https://www.protondb.com/users/388736140>

It mentions a joystick being mistaken for an XBox controller in MS Flight Simulator (I hope this is not for the wrong game), and provides a fix (although you will have to adequate it for NixOS). Maybe it's this?

> i'm also having a different issue now, which appears to have something to do with your changes to nixpkgs: steamvr fails to work properly with error code 307. according to dmesg, vrcompositor is encountering a segfault `vrcompositor[7846]: segfault at 0 ip 0000000000000000 sp 00007ffcb4c960a8 error 14 cpu 11 in vrcompositor[55c30fd5f000+44a000]`.

I've never used VR nor do I have the means to test it, but I'll try to see if I get somewhere.

> this happens even if i launch steam with `nix run -f channel:nixos-unstable steam`

I think running this would be a problem anyway, because the drivers in the steam fhsenv would come from nixos-unstable, and your system would be running with my version. And, how come the game still gets to run if there's no sysroot for pressure-vessel? Or does it somehow have one? I'm very confused now. :confused: Plus, if it doesn't work without my changes too, then it shouldn't be because of them, right?

Anyway, I have some business to attend to right now, but as soon as I get back I'll take a better look. You have surely found an interesting issue.
