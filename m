From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development: rename name to pname&version part 3
Date: Wed, 10 Nov 2021 10:46:52 +0000
Message-ID: <145265.rc746468309@nixpkgs.nixlore.dev>
In-Reply-To: <145265.patch.7678aa30b4f0@nixpkgs.nixlore.dev>
References: <145265@nixpkgs.nixlore.dev> <145265.patch.7678aa30b4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145265#discussion_r746468309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/2.8.nix b/pkgs/development/tools/build-managers/cmake/2.8.nix
> @@ -15,7 +26,8 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> -  name = "cmake-${os useNcurses "cursesUI-"}${os useQt4 "qt4UI-"}${version}";
> +  name = "cmake${os useNcurses "-cursesUI"}${os useQt4 "-qt4UI"}";

```suggestion
  pname = "cmake${os useNcurses "-cursesUI"}${os useQt4 "-qt4UI"}";
```
