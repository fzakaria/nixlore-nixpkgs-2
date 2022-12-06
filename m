From: "Shnatsel" <Shnatsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rustPlatform.buildRustPackage: build auditable binaries
Date: Tue, 06 Dec 2022 02:20:20 +0000
Message-ID: <204686.rc1040351988@nixpkgs.nixlore.dev>
In-Reply-To: <204686.rc1040255300@nixpkgs.nixlore.dev>
References: <204686@nixpkgs.nixlore.dev> <204686.rc1040255300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204686#discussion_r1040351988
X-GitHub-Login: Shnatsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/rav1e/default.nix b/pkgs/tools/video/rav1e/default.nix
> @@ -13,17 +13,19 @@ in rustPlatform.buildRustPackage rec {
> [...]
>    nativeBuildInputs = [ nasm cargo-c ];
>    buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
>  
>    checkType = "debug";
>  
>    postBuild = ''
> -    cargo cbuild --release --frozen --prefix=${placeholder "out"} --target ${rustTargetPlatformSpec}
> +    $cargoCommand cbuild --release --frozen --prefix=${placeholder "out"} --target ${rustTargetPlatformSpec}

Hey! `cargo auditable` author here 👋 

I'll see what I can do about providing a robust way of using `cargo auditable` as a drop-in replacement for `cargo.`

Here's the upstream issue so you can track the progress: https://github.com/rust-secure-code/cargo-auditable/issues/89
