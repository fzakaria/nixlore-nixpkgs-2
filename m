From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: build node dependencies with nodejs_18
Date: Wed, 10 May 2023 04:59:43 +0000
Message-ID: <230188.rc1189360285@nixpkgs.nixlore.dev>
In-Reply-To: <230188.rc1189167721@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev> <230188.rc1189167721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188#discussion_r1189360285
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

Actually it doesn't build without. With `nodejs_14` it built just fine, but with 16 and 18 this was necessary. If you can get it to build without this, that would obviously be better!
