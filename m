From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Sun, 05 Feb 2023 16:49:18 +0000
Message-ID: <213845.rc1096738510@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1096678948@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1096678948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1096738510
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -28,9 +28,39 @@ mesonConfigurePhase() {
>          echo "meson: enabled parallel building"
>      fi
>  
> +    if [[ ${checkPhase-ninjaCheckPhase} = ninjaCheckPhase && -z $dontUseMesonCheck ]]; then
> +        checkPhase=mesonCheckPhase
> +    fi

Yeah I think that's fine.
