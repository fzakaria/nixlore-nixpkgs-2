From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 05 Jan 2022 23:00:54 +0000
Message-ID: <150595.rc779193835@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779193835
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
> @@ -1,33 +1,30 @@
>  { stdenv, lib, fetchurl, unzip
> -, qt4 ? null, qmake4Hook ? null
> -, withQt5 ? false, qtbase ? null, qtmacextras ? null, qmake ? null
> +, withQt5 ? true, qtbase, qtmacextras ? null

You can drop `withQt5 ? true` now as it is not used anywhere.

Also `? null` is probably not needed.
