From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: build node dependencies with nodejs_18
Date: Tue, 09 May 2023 21:53:22 +0000
Message-ID: <230188.rc1189167721@nixpkgs.nixlore.dev>
In-Reply-To: <230188@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188#discussion_r1189167721
X-GitHub-Login: lilyinstarlight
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

Just curious, why were these necessary? It seems to be building without these inputs already on `nodejs_18`, unless I'm misunderstanding

This looks merge-ready to me otherwise though. I was just wondering about that first
