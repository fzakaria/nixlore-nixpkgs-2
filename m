From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Mon, 24 Oct 2022 02:09:46 +0000
Message-ID: <185183.rc1002825819@nixpkgs.nixlore.dev>
In-Reply-To: <185183.rc1002823269@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev> <185183.rc1002823269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#discussion_r1002825819
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  LLVM_COV = "${rustPlatform.rust.rustc.llvmPackages.llvm}/bin/llvm-cov";
> +  LLVM_PROFDATA = "${rustPlatform.rust.rustc.llvmPackages.llvm}/bin/llvm-profdata";
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/cargo-llvm-cov \
> +      --set LLVM_COV "${rustPlatform.rust.rustc.llvmPackages.llvm}/bin/llvm-cov" \
> +      --set LLVM_PROFDATA "${rustPlatform.rust.rustc.llvmPackages.llvm}/bin/llvm-profdata"

The command prints out a pretty helpful error message in situations where the environment isn't set up right:

```
$ cargo llvm-cov
error: failed to find llvm-tools-preview, please install llvm-tools-preview, or set LLVM_COV and LLVM_PROFDATA environment variables
```
