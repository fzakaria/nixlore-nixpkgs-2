From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy-sh: build node dependencies with nodejs_18
Date: Wed, 10 May 2023 10:21:14 +0000
Message-ID: <230188.rc1189696830@nixpkgs.nixlore.dev>
In-Reply-To: <230188.rc1189167721@nixpkgs.nixlore.dev>
References: <230188@nixpkgs.nixlore.dev> <230188.rc1189167721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230188#discussion_r1189696830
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

What platform are you on? It's already building with 18 on master. This PR just changes the node2nix generation stuff to use the nodejs_18 logic I thought 🤔

```
$ nix why-depends --derivation nixpkgs#{ntfy-sh,nodejs_18}
/nix/store/pj05xx902ag6ld4ranlnjpnjrdmqjvfi-ntfy-sh-2.4.0.drv
└───/nix/store/rrwxdvnp8pjzg9nr55n39db3a1m7yski-nodejs-18.16.0.drv
$ nix why-depends --derivation nixpkgs#{ntfy-sh,nodejs_16}
'flake:nixpkgs#ntfy-sh' does not depend on 'flake:nixpkgs#nodejs_16'
$ nix why-depends --derivation nixpkgs#{ntfy-sh,nodejs_14}
'flake:nixpkgs#ntfy-sh' does not depend on 'flake:nixpkgs#nodejs_14'
```
