From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Wed, 28 Sep 2022 18:03:34 +0000
Message-ID: <186689.rc982713957@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749515@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r982713957
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -32,9 +38,48 @@ stdenv.mkDerivation (args // {
> [...]
> +    then
> +      echo >&2 "error: could not find version ''${version%%-*} in .qmake.conf"
> +      echo >&2 "hint: check .qmake.conf and update the package version in Nixpkgs"
> +      exit 1
> +    fi
> +
> +    if [[ -z "$dontSyncQt" && -f sync.profile ]]; then
> +      ${self.qtbase.dev}/libexec/syncqt.pl -version "''${version%%-*}"

Fixed with help from @winterqt 
https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$pSUUcMGo7gKI_Vn7Fcdc_CkLM9rRZEIJt7uXKPLWkBM?via=nixos.org&via=matrix.org&via=nixos.dev
