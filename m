From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: build node dependencies with nodejs_18
Date: Wed, 10 May 2023 10:36:39 +0000
Message-ID: <230188.rc1189713304@nixpkgs.nixlore.dev>
In-Reply-To: <230188.rc1189167721@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev> <230188.rc1189167721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188#discussion_r1189713304
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
> @@ -1,12 +1,16 @@
> [...]
>    nodeDependencies = (import ./node-composition.nix {
>      inherit pkgs nodejs;
>      inherit (stdenv.hostPlatform) system;
> -  }).nodeDependencies;
> +  }).nodeDependencies.override {
> +    nativeBuildInputs = [ pkg-config ];
> +    buildInputs = [ pixman cairo pango ];
> +  };

Huh, that's weird... I see those same results (on `x86_64-linux` nixos-unstable) from `nix why-depends`. Still, simply changing the node2nix stuff to `nodejs_18` results in build errors that can only be fixed by including the changes in `default.nix`. Perhaps because it's a sub-derivation (`node-dependencies-ntfy`) that gets built? But that also depends on `nodejs_18` in the end... I have no clue... :(
