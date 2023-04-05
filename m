From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: allow versions higher than specified
Date: Wed, 05 Apr 2023 23:18:02 +0000
Message-ID: <204278.rc1159116626@nixpkgs.nixlore.dev>
In-Reply-To: <204278.patch.ae08ff7b7172@nixpkgs.nixlore.dev>
References: <204278@nixpkgs.nixlore.dev> <204278.patch.ae08ff7b7172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204278#discussion_r1159116626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -1,10 +1,12 @@
> [...]
> +, allowHigher ? false
> +, xcodeBaseDir ? "/Applications/Xcode.app" }:
>  
>  assert stdenv.isDarwin;
>  
>  stdenv.mkDerivation {
> -  name = "xcode-wrapper-"+version;
> +  name = "xcode-wrapper-${version}${if allowHigher then "-plus" else ""}";

```suggestion
  name = "xcode-wrapper-${lib.optionalString allowHigher then "-plus"}";
  inherit version;

```
