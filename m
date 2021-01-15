From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Fri, 15 Jan 2021 06:21:24 +0000
Message-ID: <105815.rc557891295@nixpkgs.nixlore.dev>
In-Reply-To: <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev> <105815.patch.bacce7e6c36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#discussion_r557891295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -1,48 +1,60 @@
> -{ stdenv, fetchurl, perl, unzip, glibc, zlib, setJavaClassPath }:
> +{ stdenv, fetchurl, perl, unzip, glibc, zlib, setJavaClassPath, lib, darwin, openssl }:
>  
>  let
> +  platform = if stdenv.isDarwin then "darwin-amd64" else "linux-amd64";
>    common = javaVersion:
>      let
> +      javaVersionPlatform = "${javaVersion}-${platform}";

```suggestion
  common = javaVersion:
    let
      javaVersionPlatform = "${javaVersion}-${if stdenv.isDarwin then "darwin" else "linux"}-amd64";
```

I can't find where javaVersion is defined.
