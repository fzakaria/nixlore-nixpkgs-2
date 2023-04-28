From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 28 Apr 2023 17:06:37 +0000
Message-ID: <227914.rc1180637857@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1174987092@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1174987092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1180637857
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix b/pkgs/os-specific/linux/trusting-trust/tinycc/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +, mkKaemDerivation
> +, fetchurl
> +, callPackage
> +, mes
> +}:
> +let
> +  version = "unstable-2023-04-20";
> +  src = builtins.fetchTarball {

That's right, but it would happen as the very last step before landing this PR. 

Usually, contributors will host the tarball anywhere (e.g., GitHub, Web Archive, w/e) while they are iterating and going through review. Once the PR is ready, I will validate and upload the bootstrap tarball, and then we update the URL here to point to the right endpoint in `tarballs.nixos.org`, and we merge.
