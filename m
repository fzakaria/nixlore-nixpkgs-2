From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sun, 21 Aug 2022 00:11:06 +0000
Message-ID: <186689.rc950763723@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749515@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950763723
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

I can add it there but it still won't be on `PATH` as it's using something from `libexec` not `bin`. 

Should it be in both places? Done that for now.
