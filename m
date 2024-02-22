From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sblg: init at 0.5.11
Date: Thu, 22 Feb 2024 04:09:22 +0000
Message-ID: <224803.rc1498602830@nixpkgs.nixlore.dev>
In-Reply-To: <224803.patch.9aebb8e9af9b@nixpkgs.nixlore.dev>
References: <224803@nixpkgs.nixlore.dev> <224803.patch.9aebb8e9af9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224803#discussion_r1498602830
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sblg/default.nix b/pkgs/applications/misc/sblg/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ expat ];
> +
> +  configurePhase = ''
> +    ./configure PREFIX=''${!outputDev} \
> +                BINDIR=''${!outputBin}/bin \
> +                MANDIR=''${!outputMan}/share/man
> +  '';

```suggestion
  configurePhase = ''
    runHook preConfigure
    ./configure PREFIX=''${!outputDev} \
                BINDIR=''${!outputBin}/bin \
                MANDIR=''${!outputMan}/share/man
    runHook postConfigure
  '';
```

when overriding a phase, [you must call its hooks](https://github.com/NixOS/nixpkgs/blob/f8131a5a2c4e49b599cfc8a0a114dd5905ae21a0/doc/stdenv/stdenv.chapter.md#phases-sec-stdenv-phases)
