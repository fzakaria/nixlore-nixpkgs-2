From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 13 Jun 2023 19:28:50 +0000
Message-ID: <231951.rc1228601631@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1228368521@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1228368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228601631
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +, binutils-unwrapped
> +, sbsigntool
> +, rustPlatform
> +, fetchFromGitHub
> +, lib
> +}:
> +let
> +  uefiPkgs = import ../../../../. {

> I really don't want to set even more of a precedent that re-importing Nixpkgs like this is okay

:+1: :+1: :+1: :+1:  yes please don't reimport nixpkgs.  That is the path to madness.

It looks like you don't use `uefiPkgs` for anything other than the `hostPlatform` of `buildRustPackage`.  So really all that's needed is a uefi-targeted `rustc`, not a full nixpkgs, right?

If so, we should be able to sidestep the whole debate over what nixpkgs' uefi triple is, because we don't really need one.  We just need a rustc, not a complete packageset.
