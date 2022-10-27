From: "Korny666" <Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartgithg: fix execution on nixos
Date: Thu, 27 Oct 2022 05:18:04 +0000
Message-ID: <197927.rc1006411555@nixpkgs.nixlore.dev>
In-Reply-To: <197927.rc1006250943@nixpkgs.nixlore.dev>
References: <197927@nixpkgs.nixlore.dev> <197927.rc1006250943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197927#discussion_r1006411555
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -34,7 +34,11 @@ stdenv.mkDerivation rec {
> [...]
>        --prefix JAVA_HOME : ${jre} \
>        --prefix SMARTGITHG_JAVA_HOME : ${jre} \
> -    ) \
> +    )
> + 
> +    # add missing shebang for start script
> +    sed -i $out/bin/smartgit \
> +      -e '1i#!/bin/bash'

/bin/bash will be replaced in post-installation fixup as far as i know and i has tested
