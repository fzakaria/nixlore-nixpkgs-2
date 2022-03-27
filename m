From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Sun, 27 Mar 2022 22:50:24 +0000
Message-ID: <164646.rc835974148@nixpkgs.nixlore.dev>
In-Reply-To: <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r835974148
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -336,17 +364,46 @@ buildStdenv.mkDerivation ({
> [...]
> +  profilingPhase = lib.optionalString pgoSupport ''
> +    # Package up Firefox for profiling
> +    ./mach package
> +
> +    # Run profiling
> +    (
> +      export HOME=$TMPDIR
> +      export LLVM_PROFDATA=llvm-profdata \

```suggestion
      export LLVM_PROFDATA=llvm-profdata
```
