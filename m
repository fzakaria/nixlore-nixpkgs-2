From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.14.0 -> 1.0.1
Date: Fri, 20 Nov 2026 05:31:32 +0000
Message-ID: <590474.rc4638863769@nixpkgs.nixlore.dev>
In-Reply-To: <590474.patch.af8abb291531@nixpkgs.nixlore.dev>
References: <590474@nixpkgs.nixlore.dev> <590474.patch.af8abb291531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590474#discussion_r4638863769
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120053132.BawzjYY4gJMn0XOfFthXjkUGGwv2-nNY0JTMmwAxvkg@z>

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

Surely this could be `crossPkgs` or something. I don't think this is a Nixpkgs pattern. Did an AI agent come up with this one?
