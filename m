From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Mon, 04 Jul 2022 09:55:02 +0000
Message-ID: <179990.rc912835426@nixpkgs.nixlore.dev>
In-Reply-To: <179990.rc912478082@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.rc912478082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r912835426
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/renpy/default.nix b/pkgs/development/interpreters/renpy/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  patchPhase = ''
> +    cp tutorial/game/tutorial_director.rpy{m,}
> +  '';
> +
> +  buildPhase = ''
> +    python module/setup.py build
> +  '';

Changed to use `setuptoolsBuildHook` which should respect `$NIX_BUILD_CORES`.
