From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 22:34:22 +0000
Message-ID: <240433.rc1248322545@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1247958970@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1247958970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248322545
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> -      allowedRequisites = (with pkgs; [
> -        xz.out
> -        xz.bin
> -        gmp.out
> -        gnumake
> -        findutils
> -        bzip2.out
> +      disallowedRequisites = [ bootstrapTools.out ];

It does. `allowedRequisites` only enforces that those specified paths are allowed, but it doesn’t actually stop them from being from the bootstrap tools. `disallowedRequisites` enforces that they cannot be from the bootstrap tools.

It probably shouldn’t happen, but it did at least once while I was working on the reworked stdenv, and `disallowedRequisites` caught it.
