From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmakeWithQt4Gui: drop
Date: Wed, 12 May 2021 11:01:54 +0000
Message-ID: <122696.rc630939906@nixpkgs.nixlore.dev>
In-Reply-To: <122696.patch.02f013b8a484@nixpkgs.nixlore.dev>
References: <122696@nixpkgs.nixlore.dev> <122696.patch.02f013b8a484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122696#discussion_r630939906
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -7,19 +7,14 @@
> [...]
> -assert useQt4 -> withQt5 == false;
> -
>  stdenv.mkDerivation (rec {
>    pname = "cmake"
>            + lib.optionalString isBootstrap "-boot"
>            + lib.optionalString useNcurses "-cursesUI"
>            + lib.optionalString withQt5 "-qt5UI"
> -          + lib.optionalString useQt4 "-qt4UI";

Missing semicolon.
