From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exact-audio-copy: init at 1.6.0
Date: Sun, 02 Oct 2022 12:14:01 +0000
Message-ID: <194019.rc985230047@nixpkgs.nixlore.dev>
In-Reply-To: <194019.patch.c84f0b30b845@nixpkgs.nixlore.dev>
References: <194019@nixpkgs.nixlore.dev> <194019.patch.c84f0b30b845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194019#discussion_r985230047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exact-audio-copy/default.nix b/pkgs/applications/audio/exact-audio-copy/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    export WINEDLLOVERRIDES="mscoree=" # disable mono
> +    export WINEDEBUG=-all
> +    if [ ! -d "$WINEPREFIX" ] ; then
> +      mkdir -p "$WINEPREFIX"
> +      ${wine}/bin/wineboot -u
> +    fi
> +
> +    ${wine}/bin/wine ${patched_eac}/EAC.exe "$@"

```suggestion
    exec ${wine}/bin/wine ${patched_eac}/EAC.exe "$@"
```
