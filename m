From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrustc: init at 0.9
Date: Thu, 22 Apr 2021 14:18:35 +0000
Message-ID: <113817.rc618445121@nixpkgs.nixlore.dev>
In-Reply-To: <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
References: <113817@nixpkgs.nixlore.dev> <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817#discussion_r618445121
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -0,0 +1,152 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin/ $out/lib/
> +    cp run_rustc/output/prefix/bin/cargo $out/bin/cargo
> +    cp run_rustc/output/prefix/bin/rustc_binary $out/bin/rustc
> +
> +    cp -r run_rustc/output/prefix/lib/* $out/lib/
> +    cp $out/lib/rustlib/${stdenv.buildPlatform.config}/lib/*.so $out/lib/

```suggestion
    cp $out/lib/rustlib/${rust.toRustTarget stdenv.targetPlatform}/lib/*.so $out/lib/
```
