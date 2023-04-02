From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Sun, 02 Apr 2023 14:22:17 +0000
Message-ID: <223745.rc1155320860@nixpkgs.nixlore.dev>
In-Reply-To: <223745.rc1155316737@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev> <223745.rc1155316737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#discussion_r1155320860
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/generic.nix b/pkgs/development/tools/ocaml/ocamlformat/generic.nix
> @@ -28,9 +28,7 @@ buildDunePackage {
>  
>    minimumOCamlVersion = "4.08";
>  
> -  useDune2 = true;
> -
> -  strictDeps = true;

The reason we remove it is that it's the default in `buildDunePackage` already so it's redundant.

But it makes sure the dependencies are but leaking in to the wrong bucket. Native dependencies (executables) will not be mixed with libraries etc.
