From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrustc: init at 0.9
Date: Thu, 22 Apr 2021 14:17:50 +0000
Message-ID: <113817.rc618444464@nixpkgs.nixlore.dev>
In-Reply-To: <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
References: <113817@nixpkgs.nixlore.dev> <113817.patch.7240692249fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817#discussion_r618444464
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -0,0 +1,152 @@
> [...]
> +  ];
> +
> +  makeFlags = [
> +    # Use shared mrustc/minicargo/llvm instead of rebuilding them
> +    "MRUSTC=${mrustc}/bin/mrustc"
> +    "MINICARGO=${mrustc-minicargo}/bin/minicargo"
> +    "LLVM_CONFIG=${llvm_7}/bin/llvm-config"
> +    "RUSTC_TARGET=${stdenv.buildPlatform.config}"

```suggestion
    "RUSTC_TARGET=${rust.toRustTarget stdenv.targetPlatform}"
```
