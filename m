From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsx86Darwin: init
Date: Tue, 18 Oct 2022 14:15:13 +0000
Message-ID: <161657.rc998294404@nixpkgs.nixlore.dev>
In-Reply-To: <161657.patch.6a995fa92c89@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev> <161657.patch.6a995fa92c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657#discussion_r998294404
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -213,6 +213,18 @@ let
>        };
>      } else throw "i686 Linux package set can only be used with the x86 family.";
>  
> +    # x86_64-darwin packages for aarch64-darwin users to use with Rosetta for incompatible packages
> +    pkgsDarwinIntel = if stdenv.hostPlatform.isDarwin then nixpkgsFun {
> +      overlays = [ (self': super': {
> +        pkgsDarwinIntel = super';

```suggestion
    pkgsx86_64Darwin = if stdenv.hostPlatform.isDarwin then nixpkgsFun {
      overlays = [ (self': super': {
        pkgsx86_64Darwin = super';
```
