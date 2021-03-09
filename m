From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: build with cmake and fix license
Date: Tue, 09 Mar 2021 17:57:45 +0000
Message-ID: <112307.rc590595428@nixpkgs.nixlore.dev>
In-Reply-To: <112307.rc571717222@nixpkgs.nixlore.dev>
References: <112307@nixpkgs.nixlore.dev> <112307.rc571717222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112307#discussion_r590595428
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13605,13 +13605,13 @@ in
>  
>    flite = callPackage ../development/libraries/flite { };
>  
> -  fltk13 = callPackage ../development/libraries/fltk {
> +  inherit (callPackage ../development/libraries/fltk {

There are ways to do that. A common convention is to have

* pkgs/development/libraries/fltk/1.3.nix
* pkgs/development/libraries/fltk/1.4.nix
* pkgs/development/libraries/fltk/generic.nix
