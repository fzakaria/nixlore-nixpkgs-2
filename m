From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: fix gst_all_1.gst_plugins_good
Date: Tue, 23 May 2023 22:59:48 +0000
Message-ID: <231185.rc1203125688@nixpkgs.nixlore.dev>
In-Reply-To: <231185.patch.2e261a4c35a2@nixpkgs.nixlore.dev>
References: <231185@nixpkgs.nixlore.dev> <231185.patch.2e261a4c35a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231185#discussion_r1203125688
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -149,6 +147,8 @@ stdenv.mkDerivation rec {
>      "-Dqt6=disabled"
>    ] ++ lib.optionals (!gtkSupport) [
>      "-Dgtk3=disabled"
> +  ] ++ lib.optionals (!enableX11) [
> +    "-Dximagesrc=disabled" # Linux-only

This should still be conditioned on `!stdenv.isLinux` regardless, if it's Linux-only (e.g. `!enableX11 || !stdenv.isLinux` or by adding an assertion that `enableX11 -> stdenv.isLinux`)
