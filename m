From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Sun, 05 Feb 2023 12:43:04 +0000
Message-ID: <213845.rc1096678948@nixpkgs.nixlore.dev>
In-Reply-To: <213845.patch.3dea1c240461@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.patch.3dea1c240461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1096678948
X-GitHub-Login: jtojnar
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

Having this in `configurePhase` will only work when it is not overridden. But I probably would not bother with this too much until someone comes up with an use case.
