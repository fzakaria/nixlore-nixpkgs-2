From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Sat, 27 May 2023 09:08:33 +0000
Message-ID: <234367.rc1207807897@nixpkgs.nixlore.dev>
In-Reply-To: <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1207807897
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -28,6 +28,49 @@ let
> [...]
> +      inherit (stdenv) system;
> +      name = "${name}-info-dir-addenda";
> +      passAsFile = ["buildCommand"];
> +      buildCommand = ''
> +        shopt -s nullglob
> +        mkdir -p $out/share/info
> +        for pkg in ${builtins.concatStringsSep " " infoPaths}; do
> +          [[ -s $pks/share/info/dir ]] && continue || :

Typo?
