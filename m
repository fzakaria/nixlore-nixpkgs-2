From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd-tod: fix the build
Date: Sat, 20 Nov 2021 10:29:03 +0000
Message-ID: <146737.rc753660486@nixpkgs.nixlore.dev>
In-Reply-To: <146737.patch.3cabab85865a@nixpkgs.nixlore.dev>
References: <146737@nixpkgs.nixlore.dev> <146737.patch.3cabab85865a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146737#discussion_r753660486
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5307,9 +5307,17 @@ with pkgs;
>  
>    fprintd = callPackage ../tools/security/fprintd { };
>  
> -  fprintd-tod = callPackage ../tools/security/fprintd {
> +  fprintd-tod = fprintd.overrideAttrs (oldAttrs: rec {
>      libfprint = libfprint-tod;

This doesn't work now that you use `overrideAttrs` instead of `override`.
