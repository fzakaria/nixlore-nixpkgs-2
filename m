From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: Add support for butteraugli and vmaf tunes
Date: Sun, 05 Jun 2022 17:42:35 +0000
Message-ID: <159461.rc889717434@nixpkgs.nixlore.dev>
In-Reply-To: <159461.patch.397724176b47@nixpkgs.nixlore.dev>
References: <159461@nixpkgs.nixlore.dev> <159461.patch.397724176b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159461#discussion_r889717434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18172,7 +18172,9 @@ with pkgs;
>  
>    libantlr3c = callPackage ../development/libraries/libantlr3c {};
>  
> -  libaom = callPackage ../development/libraries/libaom { };
> +  libaom = callPackage ../development/libraries/libaom {
> +    libjxl = libjxl.override { enableDocs = false; }; # libavif -> libaom -> libjxl -> graphviz -> gd -> libavif

```suggestion
    # escape dependency chain with libavif
    libjxl = libjxl.override { enableDocs = false; };
```
Lets not hardcode the path as that might change in the future
