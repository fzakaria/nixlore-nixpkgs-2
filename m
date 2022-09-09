From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Fri, 09 Sep 2022 22:00:29 +0000
Message-ID: <180325.rc967509234@nixpkgs.nixlore.dev>
In-Reply-To: <180325.patch.fee7c835876b@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev> <180325.patch.fee7c835876b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#discussion_r967509234
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctz/default.nix b/pkgs/development/libraries/cctz/default.nix
> @@ -15,7 +17,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Foundation;
>  
> -  installTargets = [ "install_hdrs" "install_shared_lib" ];
> +  installTargets = [ "install_hdrs" ] ++ lib.optional (!enableStatic) "install_shared_lib"  ++ lib.optional enableStatic "install_lib";

```suggestion
  installTargets = [ "install_hdrs" ]
    ++ lib.optional (!stdenv.targetPlatform.isStatic) "install_shared_lib"
    ++ lib.optional stdenv.targetPlatform.isStatic "install_lib";
```
