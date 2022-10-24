From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Mon, 24 Oct 2022 02:05:54 +0000
Message-ID: <185183.rc1002824601@nixpkgs.nixlore.dev>
In-Reply-To: <185183.rc1002823269@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev> <185183.rc1002823269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#discussion_r1002824601
X-GitHub-Login: winterqt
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

Good point.

I wonder if just leaving it unwrapped is good UX, though -- will users know to set those environment variables intuitively?
