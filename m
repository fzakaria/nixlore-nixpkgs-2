From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gash, gash-utils: init
Date: Wed, 19 Jul 2023 22:18:17 +0000
Message-ID: <243255.rc1268733547@nixpkgs.nixlore.dev>
In-Reply-To: <243255.r1538121727@nixpkgs.nixlore.dev>
References: <243255@nixpkgs.nixlore.dev> <243255.r1538121727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243255#discussion_r1268733547
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/gash/default.nix b/pkgs/shells/gash/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://savannah/gash/gash-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-VGrsaRBo1nfFjd/BVpXbn4CGFuGfpzMi1Ppno8iXwqk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    guile_3_0  # buildPlatform's guile is needed at build time
  ];
```

Necessary for cross compilation.
