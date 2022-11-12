From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Sat, 12 Nov 2022 10:36:24 +0000
Message-ID: <195606.rc1020744830@nixpkgs.nixlore.dev>
In-Reply-To: <195606.rc1008755432@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev> <195606.rc1008755432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#discussion_r1020744830
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -64,12 +67,11 @@ let
>          patchShebangs $out/bin/crystal
>        '';
>  
> -      meta.broken = lib.versionOlder version "1.2.0" && isAarch64Darwin;
> +      meta.broken = (lib.versionOlder version "1.2.0" && isAarch64Darwin) || (lib.versionAtLeast version "1.3.0" && stdenv.system == "i686-linux") || (lib.versionAtLeast version "1.5.0" && stdenv.system == "aarch64-linux");

Applied and can confirm it works locally, thanks!

I'll leave this as unresolved, in-case one of the maintainers has any input as I'm not very familiar with nix.

edit: spoke too soon, it seems that ofborg still has an issue with the platforms (1.5.0 and Linux aarch64)
