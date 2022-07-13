From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ballerina: init at 2201.1.0
Date: Wed, 13 Jul 2022 16:27:15 +0000
Message-ID: <181319.rc920280299@nixpkgs.nixlore.dev>
In-Reply-To: <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev> <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319#discussion_r920280299
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
> @@ -0,0 +1,48 @@
> +{ ballerina, lib, writeText, runCommand, makeWrapper, fetchzip, stdenv, jdk11 }:
> +let
> +  version = "2201.1.0";
> +  codeName = "swan-lake";
> +  sha256 = "sha256-WZ6CvgnES1indYeMSuC3odDqwR2J27k+D8RktvHsELs=";
> +  jdk = jdk11;

You should instead override `jdk` in `all-packages.nix` like so:
```nix
  ballerina = callPackage ../development/compilers/ballerina {
    jdk = jdk11;
  };

```
