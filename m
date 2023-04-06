From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: allow versions higher than specified
Date: Thu, 06 Apr 2023 07:26:36 +0000
Message-ID: <204278.rc1159387590@nixpkgs.nixlore.dev>
In-Reply-To: <204278.rc1159116626@nixpkgs.nixlore.dev>
References: <204278@nixpkgs.nixlore.dev> <204278.rc1159116626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204278#discussion_r1159387590
X-GitHub-Login: jakubgs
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

Oh, you mean to use `pname`? Sure.
