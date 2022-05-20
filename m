From: "swdunlop" <swdunlop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Fri, 20 May 2022 17:13:07 +0000
Message-ID: <173671.rc878370093@nixpkgs.nixlore.dev>
In-Reply-To: <173671.rc878127070@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev> <173671.rc878127070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#discussion_r878370093
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
>  
>  buildGoPackage rec {
>    pname = "awless";

Awless still works, it just doesn't understand any AWS features newer than 2018.  I do not know why it stopped, outside of the comments we see in wallix/awless#297.  I will dig in, see if I can root out why x/sys/unix is not building on linux-aarch64 with Go 1.17.10 and how wide the damage is.
