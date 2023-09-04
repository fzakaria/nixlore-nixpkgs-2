From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 23:28:13 +0000
Message-ID: <253218.rc1315229537@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1315219145@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1315219145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1315229537
X-GitHub-Login: spikespaz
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

If you say so... I really hate deeply nested code. I was mildly offended when I first read the original, using `with` unnecessarily, extra concatenation, having deeply-nested `let` blocks, making the reading of `symlinkJoin`'s attrs arg unpleasant. Flat code and simple lists are for sure the way to go. Can you concede on this?
