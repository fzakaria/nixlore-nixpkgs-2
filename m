From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjwt: init at 1.12.1
Date: Fri, 26 Feb 2021 13:21:55 +0000
Message-ID: <114459.rc583633743@nixpkgs.nixlore.dev>
In-Reply-To: <114459.patch.dcd95747df6e@nixpkgs.nixlore.dev>
References: <114459@nixpkgs.nixlore.dev> <114459.patch.dcd95747df6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114459#discussion_r583633743
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjwt/default.nix b/pkgs/development/libraries/libjwt/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, fetchurl, autoreconfHook, pkg-config, jansson, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libjwt-${version}";
> +  version = "v1.12.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/benmcollins/libjwt/archive/${version}.tar.gz";

```suggestion
  src = fetchFromGitHub {
    owner = "benmcollins";
    repo = "libjwt";
    rev = "v${version}";
```
