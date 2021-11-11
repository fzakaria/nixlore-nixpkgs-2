From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] giflib: fix static build
Date: Thu, 11 Nov 2021 13:23:58 +0000
Message-ID: <144919.rc747495537@nixpkgs.nixlore.dev>
In-Reply-To: <144919.patch.a084839c05ac@nixpkgs.nixlore.dev>
References: <144919@nixpkgs.nixlore.dev> <144919.patch.a084839c05ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144919#discussion_r747495537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/giflib/default.nix b/pkgs/development/libraries/giflib/default.nix
> @@ -19,12 +19,20 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    nativeBuildInputs = lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
>  
>    buildInputs = [ xmlto docbook_xml_dtd_412 docbook_xsl libxml2 ];
>  
> +  passthru.tests.static = pkgsStatic.giflib;
>    meta = {

```suggestion
  passthru.tests.static = pkgsStatic.giflib;

  meta = {
```
