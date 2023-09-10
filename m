From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Sun, 10 Sep 2023 10:37:41 +0000
Message-ID: <244062.rc1320743035@nixpkgs.nixlore.dev>
In-Reply-To: <244062@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1320743035
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bambu/default.nix b/pkgs/development/compilers/bambu/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +
> +  patchPhase = ''
> +    # Patch all calls to bash
> +    find . -type f -exec sed -i 's|/bin/bash|${bash}/bin/bash|g' {} +
> +  '';
> +
> +  configurePhase = ''
> +    make -f Makefile.init

```suggestion
  configurePhase = ''
    runHook preConfigure
  
    make -f Makefile.init
```

And also `runHook postConfigure` below.
