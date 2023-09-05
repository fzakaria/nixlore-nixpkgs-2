From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Tue, 05 Sep 2023 06:39:52 +0000
Message-ID: <253218.rc1315435712@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1315219145@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1315219145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1315435712
X-GitHub-Login: Scrumplex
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

The original code wasn't really deeply nested? The reason for the separated "unnecessary" `with` block was to improve static analysis of the code. I guess it's arguable if `with` was needed at all.
