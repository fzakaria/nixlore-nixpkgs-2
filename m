From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell: 0.65.0 -> 0.67.0
Date: Sun, 31 Jul 2022 21:50:38 +0000
Message-ID: <183712.rc934043928@nixpkgs.nixlore.dev>
In-Reply-To: <183712.patch.5d34561c4ada@nixpkgs.nixlore.dev>
References: <183712@nixpkgs.nixlore.dev> <183712.patch.5d34561c4ada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183712#discussion_r934043928
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -21,32 +21,19 @@
> [...]
> -  '';
> +  cargoSha256 = "sha256-KRkPVemgK7RDWJi4TqHNqZLwpwUkx+K15u52Do+pqik=";
> +
> +  # enable pkg-config feature of zstd
> +  cargoPatches = [ ./zstd-pkg-config.patch ];
>  
>    nativeBuildInputs = [ pkg-config ]
>      ++ lib.optionals (withExtraFeatures && stdenv.isLinux) [ python3 ];

This will fix the Darwin build issue, `bindgen` is now required for `libproc` on Darwin.

```suggestion
    ++ lib.optionals (withExtraFeatures && stdenv.isLinux) [ python3 ]
    ++ lib.optionals stdenv.isDarwin [ rustPlatform.bindgenHook ];
```
