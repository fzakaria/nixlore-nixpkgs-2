From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 22:32:17 +0000
Message-ID: <253218.rc1315219145@nixpkgs.nixlore.dev>
In-Reply-To: <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1315219145
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -21,71 +24,83 @@
> [...]
> +    openal
> +    stdenv.cc.cc.lib
> +    # oshi
> +    udev
> +  ]
> +  ++ lib.optional gamemodeSupport gamemode.lib
> +  ++ lib.optional textToSpeechSupport flite
> +  ++ additionalLibs;

these could be moved back to their original spot. it makes more sense for them to be scoped to `qtWrapperArgs` as that's the only place they're used - plus it results in slightly less thunks :p
