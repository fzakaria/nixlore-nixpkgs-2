From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Mon, 10 Jan 2022 09:57:14 +0000
Message-ID: <152055.rc781036105@nixpkgs.nixlore.dev>
In-Reply-To: <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.patch.18ae40ecd1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r781036105
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-A5uVa+cRmrkVyw7MFH4QAr0VIFi18wcc2VPFvQyT9EM=";
> +
> +  buildAndTestSubdir = "cli";
> +
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [ protobuf ];
> +  buildInputs = lib.optionals stdenv.isLinux [ pkg-config udev zlib ] ++ lib.optionals stdenv.isDarwin [ IOKit Security AppKit ];

```suggestion
  nativeBuildInputs = lib.optionals stdenv.isLinux [ protobuf pkg-config ];
  buildInputs = lib.optionals stdenv.isLinux [ udev zlib ] ++ lib.optionals stdenv.isDarwin [ IOKit Security AppKit ];
```

It now fails on
```
error: failed to run custom build command for `hidapi v1.3.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/hidapi-aa6c9678cc52e062/build-script-build` (exit status: 101)
(...)
  thread 'main' panicked at 'Unable to find libudev: Could not run `"pkg-config" "--libs" "--cflags" "libudev"`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`,
  or `pkg install pkg-config` depending on your distribution.

  If you've already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.
```

Moving `pkg-config` from `buildInputs` to `nativeBuildInputs` makes it compile.
