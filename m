From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micromamba: init at 0.14.1
Date: Thu, 08 Jul 2021 09:06:38 +0000
Message-ID: <129583.rc666010817@nixpkgs.nixlore.dev>
In-Reply-To: <129583.patch.7eaf29cb05c2@nixpkgs.nixlore.dev>
References: <129583@nixpkgs.nixlore.dev> <129583.patch.7eaf29cb05c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129583#discussion_r666010817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/micromamba/default.nix b/pkgs/tools/package-management/micromamba/default.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib, stdenv, fetchFromGitHub, cmake,
> +  cli11, nlohmann_json, curl, libarchive, libyamlcpp, libsolv, reproc
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
let
  (libsolv.overrideAttrs (oldAttrs: {
    cmakeFlags = oldAttrs.cmakeFlags ++ [
      "-DENABLE_CONDA=true"  # Maybe enable this in the original libsolv package? No idea about the implications.
    ];
  }))
in
stdenv.mkDerivation rec {
```
