From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 05 Jan 2022 22:58:59 +0000
Message-ID: <150595.rc779193138@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.a98370af81bd@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.a98370af81bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779193138
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -190,8 +191,12 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
> [...]
> -  qscintilla = callPackage ../development/libraries/qscintilla {
> -    withQt5 = true;
> +  qscintilla = if stdenv.isDarwin then
> +    callPackage ../development/libraries/qscintilla {
> +      inherit (qt5) qmake qtbase qtmacextras;
> +  } else
> +    callPackage ../development/libraries/qscintilla {
> +      inherit (qt5) qmake qtbase;

Are you 100% sure you need to do this?

`development/libraries/qoauth/default.nix` seems to access `qmake` and `qtbase` just fine and `qtmacextras` should not be an issue on Linux unless it is required and lazy evaluation should not require it.

Maybe just simple `qscintilla = callPackage ../development/libraries/qscintilla { };` works?
