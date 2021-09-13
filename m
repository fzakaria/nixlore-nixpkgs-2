From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Mon, 13 Sep 2021 13:42:23 +0000
Message-ID: <127790.rc707346675@nixpkgs.nixlore.dev>
In-Reply-To: <127790.patch.8b565e95a470@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.patch.8b565e95a470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r707346675
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-shell.nix b/pkgs/development/r-modules/generate-shell.nix
> @@ -5,13 +5,16 @@ stdenv.mkDerivation {
>  
>    buildCommand = "exit 1";
>  
> -  buildInputs = [ wget ];
> +  buildInputs = [ wget
> +                cacert
> +                nix];

The spacing here looks a bit funny. Two options which are consistent with the rest of nixpkgs are:

```
  buildInputs = [
    wget
    cacert
    nix
  ];
  ```
or
```
  buildInputs = [ wget cacert nix ];
```
