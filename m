From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 0.11.5 -> 0.11.6
Date: Thu, 18 May 2023 21:00:25 +0000
Message-ID: <231911.rc1198298810@nixpkgs.nixlore.dev>
In-Reply-To: <231911.patch.9f1a8f1ed14d@nixpkgs.nixlore.dev>
References: <231911@nixpkgs.nixlore.dev> <231911.patch.9f1a8f1ed14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231911#discussion_r1198298810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pixelfed/composer-env.nix b/pkgs/servers/web-apps/pixelfed/composer-env.nix
> @@ -4,16 +4,11 @@
> [...]
> -
> -  filterSrc = src:
> -    builtins.filterSource (path: type: type != "directory" || (baseNameOf path != ".git" && baseNameOf path != ".git" && baseNameOf path != ".svn")) src;
> -
>    buildZipPackage = { name, src }:
>      stdenv.mkDerivation {
>        inherit name src;
> -      nativeBuildInputs = [ unzip ];

You used an older composer2nix here, right?
