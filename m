From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Thu, 29 Sep 2022 07:55:44 +0000
Message-ID: <192649.rc983188393@nixpkgs.nixlore.dev>
In-Reply-To: <192649.rc979073490@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev> <192649.rc979073490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r983188393
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-directory-server/default.nix b/pkgs/servers/apache-directory-server/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, adoptopenjdk-jre-openj9-bin-11, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "apache-directory-server";
> +  version = "2.0.0.AM26";
> +
> +  src = builtins.fetchTarball {

`builtins.fetchTarball` is not allowed in restricted mode, see [here](https://discourse.nixos.org/t/why-is-fetchtarball-not-mentioned-in-chapter-11-fetchers-of-the-nixpkgs-manual/15319/2).

While the direct equivalent is `pkgs.fetchzip`, I think using `pkgs.fetchurl` is also possible, since the tarball will still be automatically unpacked in `unpackPhase`.
