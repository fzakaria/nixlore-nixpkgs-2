From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: add `jackSession` option
Date: Wed, 23 Dec 2020 15:22:08 +0000
Message-ID: <105382.rc548009971@nixpkgs.nixlore.dev>
In-Reply-To: <105382.rc548006651@nixpkgs.nixlore.dev>
References: <105382@nixpkgs.nixlore.dev> <105382.rc548006651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105382#discussion_r548009971
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qjackctl/default.nix b/pkgs/applications/audio/qjackctl/default.nix
> @@ -1,4 +1,8 @@
> -{ stdenv, mkDerivation, fetchurl, pkgconfig, alsaLib, libjack2, dbus, qtbase, qttools, qtx11extras }:
> +{ stdenv, mkDerivation, fetchurl
> +, pkgconfig, alsaLib, libjack2, dbus, qtbase, qttools, qtx11extras
> +# Enable jack session support
> +, jackSession ? false

> The option is disabled by default for the following reasons:
> 1.The JACK-Session API is deprecated: https://jackaudio.org/api/group__JackSessionManagerAPI.html
> 2. Disabling this feature allows to use qjackctl with PipeWire
