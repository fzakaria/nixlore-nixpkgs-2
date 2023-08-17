From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.json-stream: 2.3.0 -> 2.3.2, python311Packages.json-stream-rs-tokenizer: 0.4.16 -> 0.4.22
Date: Thu, 17 Aug 2023 06:17:30 +0000
Message-ID: <249642.rc1296724191@nixpkgs.nixlore.dev>
In-Reply-To: <249642.patch.83842abd0dc0@nixpkgs.nixlore.dev>
References: <249642@nixpkgs.nixlore.dev> <249642.patch.83842abd0dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249642#discussion_r1296724191
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
> @@ -1,69 +1,48 @@
> [...]
> +    setuptools
> +    setuptools-rust
> +    wheel
>    ];
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [
> -    darwin.libiconv
> -  ];

`libiconv` is required for darwin.
```
"/private/tmp/nix-build-python3.11-json-stream-rs-tokenizer-0.4.22.drv-0/source/target/release/deps/libjson_stream_rs_tokenizer.dylib" "-Wl,-dead_strip" "-dynamiclib" "-Wl,-dylib" "-nodefaultlibs" "-undefined" "dynamic_lookup" "-Wl,-install_name,@rpath/json_stream_rs_tokenizer.cpython-311-darwin.so"
    = note: ld: library not found for -liconv
            clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
  error: could not compile `json-stream-rs-tokenizer` (lib) due to previous error
```
