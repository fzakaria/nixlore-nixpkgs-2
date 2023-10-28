From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sat, 28 Oct 2023 20:51:35 +0000
Message-ID: <257780.rc1375320420@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1375320207@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1375320207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1375320420
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,243 +1,51 @@
> [...]
> -, mesa
> -, runCommand
> +{ lib
> +, stdenv
> +, llvmPackages_10
> +, darwin
> +, callPackage
> +, python310

When the user wants to override python, should they `(blenderVersions.override { python = ...; }.stable` or `blender.override { python = ...; }`?
