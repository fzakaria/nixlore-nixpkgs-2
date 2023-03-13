From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2: 1.18.2 -> 1.18.10
Date: Mon, 13 Mar 2023 22:55:04 +0000
Message-ID: <220902.rc1134696940@nixpkgs.nixlore.dev>
In-Reply-To: <220902.rc1134667747@nixpkgs.nixlore.dev>
References: <220902@nixpkgs.nixlore.dev> <220902.rc1134667747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220902#discussion_r1134696940
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,45 +1,73 @@
> [...]
> +      rdflib
> +    ]))
> +    serd
> +    sord
>    ];
>  
>    buildInputs = [
> +    gtk2

Yeah, I was lazy and just pulled in everything that default `meson` build wanted:

```
lv2> Run-time dependency gtk+-2.0 found: NO (tried pkgconfig)
lv2> plugins/eg-sampler.lv2/meson.build:17:0: ERROR: Dependency "gtk+-2.0" not found, tried pkgconfig
```

I'll spend some time trying to disable those depends.
