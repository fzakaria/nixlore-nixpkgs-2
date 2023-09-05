From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Tue, 05 Sep 2023 12:05:05 +0000
Message-ID: <253218.rc1315799338@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1315219145@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1315219145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1315799338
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

i wouldn't call what's currently in master "deeply nested" honestly; there's only one `let; in` statement in the entire main body of the expression. the use of `with xorg;` is also not *super* pointless imo, but i can a see it being a very small qol thing.

but overall, i still think this is a very subjective cosmetic change and i don't see a reason to adopt it, especially when evaluation time is a bit better off without it. it's fine how it is in master really, but i would welcome the removal of `with xorg;` and the extra concatenation here
