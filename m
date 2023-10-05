From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Thu, 05 Oct 2023 04:49:54 +0000
Message-ID: <242101.rc1346778202@nixpkgs.nixlore.dev>
In-Reply-To: <242101.patch.52bdc84582b4@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.patch.52bdc84582b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1346778202
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lambda-lisp/default.nix b/pkgs/development/interpreters/lambda-lisp/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    make
> +
> +    mkdir -p ./build
> +    cp $blcSrc ./build/Blc.S
> +    cp $flatSrc ./build/flat.lds
> +    cd build;
> +    cat Blc.S | sed -e 's/#define.*TERMS.*//' > Blc.ext.S;
> +    cc -c -DTERMS=50000000 -o Blc.o Blc.ext.S

```suggestion
    $CC -c -DTERMS=50000000 -o Blc.o Blc.ext.S
```
