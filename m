From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 07:50:59 +0000
Message-ID: <209870.rc1130604030@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.5f57c2e0f97a@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.5f57c2e0f97a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130604030
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/checksum.nix b/pkgs/development/compilers/gcc/common/checksum.nix
> @@ -0,0 +1,39 @@
> [...]
> +, stdenv
> +, nukeReferences
> +, langC
> +, langCC
> +}:
> +
> +let
> +  enableChecksum = (with stdenv; buildPlatform==hostPlatform && hostPlatform==targetPlatform) && langC && langCC;

Minor: whitespace is inconsistent with the rest of `nixpkgs`. Should be `buildPlatform == hostPlatform && hostPlatform == targetPlatform`.
