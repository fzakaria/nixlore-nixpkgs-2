From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocl-icd: update platforms, remove outdated postPatch
Date: Tue, 05 Oct 2021 21:54:58 +0000
Message-ID: <137342.rc722735598@nixpkgs.nixlore.dev>
In-Reply-To: <137342.patch.9a8a35786a13@nixpkgs.nixlore.dev>
References: <137342@nixpkgs.nixlore.dev> <137342.patch.9a8a35786a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137342#discussion_r722735598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
> @@ -6,10 +6,11 @@
> [...]
> -
> -stdenv.mkDerivation rec {
> -  pname = "ocl-icd";
> +let
>    version = "2.3.1";
> +in stdenv.mkDerivation {
> +  pname = "ocl-icd";
> +  inherit version;

```suggestion
stdenv.mkDerivation rec {
  pname = "ocl-icd";
  version = "2.3.1";
```
