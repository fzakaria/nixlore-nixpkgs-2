From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Wed, 23 Mar 2022 02:07:46 +0000
Message-ID: <165303.rc832775189@nixpkgs.nixlore.dev>
In-Reply-To: <165303.patch.e0476d93fe71@nixpkgs.nixlore.dev>
References: <165303@nixpkgs.nixlore.dev> <165303.patch.e0476d93fe71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165303#discussion_r832775189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
> @@ -42,9 +42,9 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
>      make loader/wine64-preloader NIX_LDFLAGS="" NIX_LDFLAGS_${stdenv.cc.suffixSalt}=""
>    '';
>  }) // rec {
> -  inherit src;
> +  inherit version src;
>  
> -  name = if supportFlags.waylandSupport then "${prevName}-wayland" else prevName;
> +  pname = if supportFlags.waylandSupport then "${prevName}-wayland" else prevName;

```suggestion
  pname = prevName + lib.optionalString supportFlags.waylandSupport "wayland";
```
