From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Qt 5.15.3
Date: Sun, 31 Oct 2021 12:58:30 +0000
Message-ID: <143852.rc739807460@nixpkgs.nixlore.dev>
In-Reply-To: <143852.patch.27b6cf244519@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev> <143852.patch.27b6cf244519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852#discussion_r739807460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -31,6 +31,23 @@ mkDerivation (args // {
> [...]
> +        && ! grep -q -F "''${version%%-*}" .qmake.conf 2>/dev/null
> +    then
> +      echo >&2 "error: could not find version ''${version%%-*} in .qmake.conf"
> +      echo >&2 "hint: check .qmake.conf and update the package version in Nixpkgs"
> +      exit 1
> +    fi
> +
> +    if [[ -z "$dontSyncQt" ]] && [[ -f sync.profile ]]; then

```suggestion
    if [[ -z "$dontSyncQt" && -f sync.profile ]]; then
```
