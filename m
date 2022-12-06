From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rustPlatform.buildRustPackage: build auditable binaries
Date: Tue, 06 Dec 2022 01:45:37 +0000
Message-ID: <204686.rc1040337172@nixpkgs.nixlore.dev>
In-Reply-To: <204686.rc1040255300@nixpkgs.nixlore.dev>
References: <204686@nixpkgs.nixlore.dev> <204686.rc1040255300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204686#discussion_r1040337172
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

> Due to the complexity of this, I think it is worth a separate issue once this is merged

That's fine but I do think it's something that should be resolved before `auditable` is made the default.

`$cargoCommand` in an "extra" step like it is here isn't too bad but much easier for everyone if people don't need to know about it.

Should also mean that it works without changes for packages that have cmake, make, meson, etc build systems calling `cargo`.
