From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Tue, 03 Oct 2023 12:39:47 +0000
Message-ID: <212119.rc1344033739@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1343806081@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1343806081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1344033739
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    cp -r ${bpftool}/include $OUT_DIR/workspace
> +    cd ${cargoRoot}
> +    cargo build --release
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    install -Dm 755 target/release/ecc-rs $out/bin/

> May because use `stdenv.mkDerivation`

Could it be because `build.rs` is removed?
