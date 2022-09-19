From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Mon, 19 Sep 2022 00:25:52 +0000
Message-ID: <186689.rc973803097@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749515@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r973803097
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

I put a FIXME here since I still don't know how to fix this and having it work at all is probably more important than cross compilation.
