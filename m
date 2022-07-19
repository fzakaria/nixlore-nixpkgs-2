From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt515: fix on darwin
Date: Tue, 19 Jul 2022 04:58:20 +0000
Message-ID: <182035.rc924059409@nixpkgs.nixlore.dev>
In-Reply-To: <182035.patch.9cc292055888@nixpkgs.nixlore.dev>
References: <182035@nixpkgs.nixlore.dev> <182035.patch.9cc292055888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182035#discussion_r924059409
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -195,7 +195,10 @@ stdenv.mkDerivation {
>        # ignore "is only available on macOS 10.12.2 or newer" in obj-c code
>        "-Wno-error=unguarded-availability"
>      ]
> -    ++ lib.optionals withGtk3 [
> +    ++ lib.optionals ((compareVersion "5.15.0" >= 0) && stdenv.isDarwin) [

`versionGreater`?
