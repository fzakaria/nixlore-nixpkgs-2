From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-remote-hg: fix; refactor
Date: Thu, 16 Jul 2020 20:55:16 +0000
Message-ID: <93298.rc456072408@nixpkgs.nixlore.dev>
In-Reply-To: <93298.patch.8c05e036ea48@nixpkgs.nixlore.dev>
References: <93298@nixpkgs.nixlore.dev> <93298.patch.8c05e036ea48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93298#discussion_r456072408
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,36 +1,38 @@
> -{ stdenv, lib, fetchFromGitHub, mercurial, makeWrapper
> +{ stdenv, lib, fetchFromGitHub, python3Packages, makeWrapper
>  , asciidoc, xmlto, docbook_xsl, docbook_xml_dtd_45, libxslt, libxml2
>  }:
>  
>  stdenv.mkDerivation rec {

Can't we use buildPythonApplication? This brings in wrapPython and does that postFixup thingy etc.
