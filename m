From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sun, 29 Oct 2023 11:19:28 +0000
Message-ID: <257780.rc1375417184@nixpkgs.nixlore.dev>
In-Reply-To: <257780.rc1375320207@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.rc1375320207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1375417184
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

(moving the conversation back from [matrix](https://matrix.to/#/%23dev%3Anixos.org/%24N4UWVWsm6lh72clnVbJ-ongpUtbs77n8owzhty1WkM8?via=someonex.net&via=matrix.org&via=snug.si&via=turbo.ooo)) What you could do is remove any mentions of python from `default.nix`, and take both `python310Packages` and `pythonPackages ? python310Packages` in `generic.nix`

But I'm not saying you should. This is susceptible to yak shaving
