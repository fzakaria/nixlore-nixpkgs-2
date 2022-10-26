From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartgithg: fix execution on nixos
Date: Wed, 26 Oct 2022 22:47:31 +0000
Message-ID: <197927.rc1006250943@nixpkgs.nixlore.dev>
In-Reply-To: <197927.patch.1e8caec4164a@nixpkgs.nixlore.dev>
References: <197927@nixpkgs.nixlore.dev> <197927.patch.1e8caec4164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197927#discussion_r1006250943
X-GitHub-Login: jraygauthier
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

`/bin/bash` does not exist on nixos.
You can use `${pkgs.bash}/bin/bash` instead.
