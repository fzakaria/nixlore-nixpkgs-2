From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Fri, 26 Aug 2022 21:01:53 +0000
Message-ID: <185507.rc956445166@nixpkgs.nixlore.dev>
In-Reply-To: <185507.rc956422807@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.rc956422807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r956445166
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -1,25 +1,43 @@
> [...]
> +, tzdata
> +, gdb
> +, Foundation
> +, callPackage
> +, targetPackages
> +, fetchpatch
> +, bash
> +, installShellFiles

https://github.com/nix-community/nixpkgs-fmt

![Bildschirmfoto von 2022-08-26 22-53-12](https://user-images.githubusercontent.com/23431373/186989157-f4614ae3-5950-45de-a7b1-f71ce805c003.png)

Same applies to the `Inputs` lists. The [manual's style guide](https://nixos.org/manual/nixpkgs/stable/#sec-syntax) says that one-liners are also fine, but I find that it tends to look not great when you start adding `lib.optionals` to those, so you then switch to multi-line lists and now you have different styles of lists right next to each other which also doesn't look great. I think there's also an argument to be made about it being easier for Git to resolve merge conflicts with the multi-line variant? But I don't have to deal with such situations all too often so this is just from hearsay.
