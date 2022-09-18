From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: init at 0.4.13
Date: Sun, 18 Sep 2022 15:26:14 +0000
Message-ID: <185183.rc973737387@nixpkgs.nixlore.dev>
In-Reply-To: <185183.rc973628566@nixpkgs.nixlore.dev>
References: <185183@nixpkgs.nixlore.dev> <185183.rc973628566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185183#discussion_r973737387
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rm tests/test.rs
> +  '';
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +  buildInputs = [ libllvm ];
> +
> +  LLVM_COV = "${rustPlatform.rust.rustc.llvmPackages.llvm}/bin/llvm-cov";
> +  LLVM_PROFDATA = "${rustPlatform.rust.rustc.llvmPackages.llvm}/bin/llvm-profdata";

They would be required for the tests (which are disabled at the moment).
