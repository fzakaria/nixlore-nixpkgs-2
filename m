From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Fri, 19 May 2023 17:14:55 +0000
Message-ID: <232713.rc1199195485@nixpkgs.nixlore.dev>
In-Reply-To: <232713.patch.e3ef6258965f@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev> <232713.patch.e3ef6258965f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#discussion_r1199195485
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27722,15 +27722,18 @@ with pkgs;
>  
>    usermount = callPackage ../os-specific/linux/usermount { };
>  
> -  util-linux = if stdenv.isLinux then callPackage ../os-specific/linux/util-linux { }
> -              else unixtools.util-linux;
> +  util-linux = (callPackage ../os-specific/linux/util-linux { }).override {

```suggestion
  util-linux = callPackage ../os-specific/linux/util-linux {
    capabilitiesSupport = stdenv.isLinux;
    writeSupport = stdenv.isLinux;
    shadowSupport = stdenv.isLinux;
  };
```
Is probably the preferred style. Or maybe moving these defaults into the `default.nix` instead of in `all-packages.nix`? Not sure what the current best-practice is :thinking:
