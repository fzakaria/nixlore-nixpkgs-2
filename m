From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sun, 21 Aug 2022 00:41:51 +0000
Message-ID: <186689.rc950765776@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749515@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950765776
X-GitHub-Login: SuperSandro2000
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

Having it in both places makes no difference. For cross compiling it needs to be in nativeBuildInputs or use some variant of buildPackages which I am not very familiar with.
