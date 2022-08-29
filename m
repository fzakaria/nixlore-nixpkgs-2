From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-workspaces: init at 0.2.35
Date: Mon, 29 Aug 2022 20:11:05 +0000
Message-ID: <188651.rc957752171@nixpkgs.nixlore.dev>
In-Reply-To: <188651.patch.c5d03ea1cf4a@nixpkgs.nixlore.dev>
References: <188651@nixpkgs.nixlore.dev> <188651.patch.c5d03ea1cf4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188651#discussion_r957752171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-workspaces/default.nix b/pkgs/development/tools/rust/cargo-workspaces/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl zlib libssh2 libgit2 ] ++ (
> +    lib.optionals stdenv.isDarwin
> +      (with darwin.apple_sdk.frameworks;
> +      ([ IOKit Security CoreFoundation AppKit ]
> +        ++ (lib.optionals stdenv.isAarch64 [ System ])))
> +  );

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ openssl zlib libssh2 libgit2 ]
    ++ lib.optionals stdenv.isDarwin [ AppKit CoreFoundation IOKit Security System ];
```
