From: "temidaradev" <temidaradev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.14.0 -> 1.2.1
Date: Fri, 20 Nov 2026 09:04:01 +0000
Message-ID: <590474.rc4640472834@nixpkgs.nixlore.dev>
In-Reply-To: <590474.rc4638863769@nixpkgs.nixlore.dev>
References: <590474@nixpkgs.nixlore.dev> <590474.rc4638863769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590474#discussion_r4640472834
X-GitHub-Login: temidaradev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120090401.yxFzWz4MfSOiNZtIyO8I_vGRhi_sptU-ihhbMpLkNJI@z>

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -2,61 +2,88 @@
> [...]
> +
> +  # Kopuz embeds its source plugins as WASI Preview 2 components.
> +  wasiPkgs = import pkgs.path {
> +    localSystem = stdenv.buildPlatform;
> +    crossSystem = lib.systems.examples.wasm32-wasip1 // {
> +      rust.rustcTarget = "wasm32-wasip2";
> +    };
> +  };

hmm yeah ur right i will change it soon
