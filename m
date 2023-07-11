From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Tue, 11 Jul 2023 21:49:14 +0000
Message-ID: <236274.rc1260317862@nixpkgs.nixlore.dev>
In-Reply-To: <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1260317862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, libxml2
> +, libffi
> +, makeWrapper
> +, hip
> +, rocmSupport ? false
> +}:
> +
> +clang15Stdenv.mkDerivation {

```suggestion
let
  inherit (llvmPackages_15) stdenv;
in
stdenv.mkDerivation {
```
