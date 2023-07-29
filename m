From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add pkgsCross.powernv.linux_latest to tests.cross.sanity
Date: Sat, 29 Jul 2023 19:32:10 +0000
Message-ID: <245970.rc1278375588@nixpkgs.nixlore.dev>
In-Reply-To: <245970.rc1278185122@nixpkgs.nixlore.dev>
References: <245970@nixpkgs.nixlore.dev> <245970.rc1278185122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245970#discussion_r1278375588
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -133,6 +133,7 @@ let
>      pkgs.pkgsMusl.stdenv
>      pkgs.pkgsLLVM.stdenv
>      pkgs.pkgsStatic.bash
> +    pkgs.pkgsCross.powernv.linux_latest

Note: these expressions are not built automatically by anything, anywhere (not Hydra, not OfBorg).  It's an (executable) list of reminders for people who are doing large refactorings, so they can easily check that they aren't breaking things they personally don't use often.

Shall I split `sanity` into `sanity-small` and `sanity-full`?

The kernel builds need to be in here somewhere.  The kernel has totally bespoke and different build processes for different architectures (yuck, I know).
