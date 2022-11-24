From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtwebengine: build using python3
Date: Thu, 24 Nov 2022 09:52:31 +0000
Message-ID: <202632.rc1031307529@nixpkgs.nixlore.dev>
In-Reply-To: <202632.patch.523a65c91e2f@nixpkgs.nixlore.dev>
References: <202632@nixpkgs.nixlore.dev> <202632.patch.523a65c91e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202632#discussion_r1031307529
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -63,7 +63,18 @@ let
> [...]
> -    qtwebengine = lib.optionals stdenv.isDarwin [
> +    qtwebengine = [
> +      (fetchpatch {
> +        url = "https://github.com/archlinux/svntogit-packages/raw/372ae3de526f783bdcb5d51b997fbf511055466a/trunk/qt5-webengine-python3.patch";
> +        hash = "sha256-rUSDwTucXVP3Obdck7LRTeKZ+JYQSNhQ7+W31uHZ9yM=";
> +      })
> +      (fetchpatch {
> +        url = "https://github.com/archlinux/svntogit-packages/raw/372ae3de526f783bdcb5d51b997fbf511055466a/trunk/qt5-webengine-chromium-python3.patch";

I had no idea they've had added python 3 support so late, we should thank the Arch maintainers.
