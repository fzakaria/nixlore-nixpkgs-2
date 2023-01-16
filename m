From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 16 Jan 2023 15:24:58 +0000
Message-ID: <209870.rc1071362606@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1071362606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -178,7 +178,8 @@ stdenv.mkDerivation ({
>    };
>  
>    # Used by libgcc, elf-header, and others to determine ABI
> -  passthru = { inherit version; minorRelease = version; };
> +  passthru = { inherit version; minorRelease = version;
> +               isFromBootstrapFiles = false; };

```suggestion
  passthru = {
    inherit version;
    minorRelease = version;
    isFromBootstrapFiles = false;
  };
```
