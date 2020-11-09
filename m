From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.12.0 -> 1.0.0-alpha
Date: Mon, 09 Nov 2020 18:02:08 +0000
Message-ID: <102968.rc520011326@nixpkgs.nixlore.dev>
In-Reply-To: <102968.patch.2e1400173b9d@nixpkgs.nixlore.dev>
References: <102968@nixpkgs.nixlore.dev> <102968.patch.2e1400173b9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102968#discussion_r520011326
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -1,64 +1,44 @@
> [...]
> +  cargoBuildFlags = stdenv.lib.optional gitImportSupport "--features=git";
> +  LIBCLANG_PATH = "${libclang}/lib";
> 
>    doCheck = false;
> +  nativeBuildInputs = [ pkg-config clang ];
> +  buildInputs = [ openssl libclang libsodium xxHash zstd ]
> +    ++ (stdenv.lib.optionals gitImportSupport [ libgit2 ])
> +    ++ (stdenv.lib.optionals stdenv.isDarwin [ CoreServices Security SystemConfiguration ]);

    ++ stdenv.lib.optionals stdenv.isDarwin
```suggestion
    ++ stdenv.lib.optionals gitImportSupport [ libgit2 ]
    ++ stdenv.lib.optionals stdenv.isDarwin
      (with darwin.apple_sdk.frameworks; [ CoreServices Security SystemConfiguration ]);
```
