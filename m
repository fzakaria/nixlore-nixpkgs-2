From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] t3code: 0.1.8 -> 0.1.16
Date: Fri, 20 Nov 2026 19:15:36 +0000
Message-ID: <589125.rc4646646683@nixpkgs.nixlore.dev>
In-Reply-To: <589125.rc4645569555@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev> <589125.rc4645569555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#discussion_r4646646683
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120191536.tZvEQyC3-nlSuXlS22SZe39n9-YvN6AMOt2PCgkb6og@z>

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -176,9 +209,15 @@ stdenv.mkDerivation (
>  
>        makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop \
>          --add-flags "$out"/libexec/t3code/apps/desktop \
> +        --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop" \
>          --inherit-argv0
>      ''

`package.nix` already sets the path for normal launches, but the inner default covers direct `t3code.unwrapped` launches, so the `t3code://` handler points to T3 Code instead of plain electron
