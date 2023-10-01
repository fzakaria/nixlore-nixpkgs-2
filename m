From: "jakuzure" <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sun, 01 Oct 2023 09:14:46 +0000
Message-ID: <258236.rc1342104830@nixpkgs.nixlore.dev>
In-Reply-To: <258236.rc1342020725@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev> <258236.rc1342020725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1342104830
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12593,7 +12593,10 @@ with pkgs;
>  
>    rnv = callPackage ../tools/text/xml/rnv { };
>  
> -  roam-research = callPackage ../applications/office/roam-research { };
> +  # Using import because otherwise `.override` would override the `default.nix` arguments.
> +  roam-research = import ../applications/office/roam-research {
> +      inherit stdenv callPackage;
> +    };

So I'd have to change default.nix to this?

```{ stdenv, callPackage, ... }@args:
let
  extraArgs = removeAttrs args [ "callPackage" ];
in
if stdenv.isDarwin then
  callPackage ./darwin.nix (extraArgs // { })
else
  callPackage ./linux.nix (extraArgs // { })
```
