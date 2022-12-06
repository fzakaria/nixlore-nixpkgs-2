From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rustPlatform.buildRustPackage: build auditable binaries
Date: Tue, 06 Dec 2022 00:50:53 +0000
Message-ID: <204686.rc1040272334@nixpkgs.nixlore.dev>
In-Reply-To: <204686.rc1040255300@nixpkgs.nixlore.dev>
References: <204686@nixpkgs.nixlore.dev> <204686.rc1040255300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204686#discussion_r1040272334
X-GitHub-Login: zowoq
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

> How do we stop the wrapper from recursively calling itself? Looks like cargo-auditable just calls `cargo` directly

Make `cargo` into `cargo-unwrapped`, substitute `cargo` for `cargo-unwrapped` in `cargo-auditable` and then wrap it?
