From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: prefer meson commands over ninja
Date: Sun, 08 Oct 2023 20:27:13 +0000
Message-ID: <213845.rc1349772288@nixpkgs.nixlore.dev>
In-Reply-To: <213845.rc1096678948@nixpkgs.nixlore.dev>
References: <213845@nixpkgs.nixlore.dev> <213845.rc1096678948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213845#discussion_r1349772288
X-GitHub-Login: Artturin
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

I found only one usage of an overridden configurePhase with meson.
https://github.com/NixOS/nixpkgs/pull/259835
