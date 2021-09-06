From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 06 Sep 2021 22:04:59 +0000
Message-ID: <136924.rc703080497@nixpkgs.nixlore.dev>
In-Reply-To: <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.patch.7e48cc9be6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r703080497
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/blink/default.nix b/pkgs/applications/networking/instant-messengers/blink/default.nix
> @@ -1,68 +1,93 @@
> [...]
> -, gnutls, libvpx, makeDesktopItem, mkDerivationWith }:
> -
> -mkDerivationWith python2Packages.buildPythonApplication rec {
> +{ lib, python37Packages, libvncserver, xorg, makeDesktopItem
> +, mkDerivationWith, fetchFromGitHub, callPackage }:
> +let
> +  # using Python 3.7 because python3-application requires older than 3.8
> +  python37Packages' = python37Packages.override {

should probably use packageOverrides: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#overriding-python-packages-overriding-python-packages
