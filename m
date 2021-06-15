From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: enable utf-8
Date: Tue, 15 Jun 2021 00:36:12 +0000
Message-ID: <126627.rc651365231@nixpkgs.nixlore.dev>
In-Reply-To: <126627.patch.ed4769d3f461@nixpkgs.nixlore.dev>
References: <126627@nixpkgs.nixlore.dev> <126627.patch.ed4769d3f461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126627#discussion_r651365231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
> @@ -27,6 +27,7 @@ in stdenv.mkDerivation {
>    configureFlags = optional (!stdenv.hostPlatform.isRiscV && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) "--enable-jit" ++ [
>      "--enable-unicode-properties"

According to the docs here https://www.pcre.org/original/doc/html/pcrebuild.html#SEC7 this option already enforces ``--enable-utf8``. I think we can close this.
