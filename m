From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 05 Jan 2022 23:03:03 +0000
Message-ID: <150595.rc779194735@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.8dfa51682458@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.8dfa51682458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779194735
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8151,13 +8151,14 @@ in {
>  
>    qreactor = callPackage ../development/python-modules/qreactor { };
>  
> -  qscintilla-qt4 = callPackage ../development/python-modules/qscintilla { };
> +  qscintilla-qt4 = callPackage ../development/python-modules/qscintilla-qt4 { };
>  
>    qscintilla-qt5 = pkgs.libsForQt5.callPackage ../development/python-modules/qscintilla-qt5 {
> +    inherit (pkgs.qt5) qtbase;

Is this needed?
