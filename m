From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDicts: fix spanish-language dictionaries
Date: Fri, 17 Feb 2023 17:08:22 +0000
Message-ID: <196484.rc1110092627@nixpkgs.nixlore.dev>
In-Reply-To: <196484.patch.eddb6a1b6241@nixpkgs.nixlore.dev>
References: <196484@nixpkgs.nixlore.dev> <196484.patch.eddb6a1b6241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196484#discussion_r1110092627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -48,11 +48,11 @@ let
>        nativeBuildInputs = [ bash coreutils which zip unzip ];
>        patchPhase = ''
>          substituteInPlace ortograf/herramientas/make_dict.sh \
> -           --replace /bin/bash bash \
> +           --replace /bin/bash /bin/sh \

Is this used at build time or runtime? We should probably replace it with an absolute path to bash or runtimeShell
