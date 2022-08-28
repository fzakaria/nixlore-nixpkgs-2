From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] move-cli: init at unstable-2022-08-28
Date: Sun, 28 Aug 2022 20:48:33 +0000
Message-ID: <188655.rc956779940@nixpkgs.nixlore.dev>
In-Reply-To: <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev> <188655.patch.aacd726dc8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655#discussion_r956779940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      verifyCargoDeps = true;
> +
> +      nativeBuildInputs = [ pkg-config ];
> +      buildInputs = [ openssl zlib git ] ++ lib.optionals stdenv.isDarwin
> +        (with darwin.apple_sdk.frameworks;
> +        ([ IOKit Security CoreFoundation AppKit ]
> +          ++ (lib.optionals stdenv.isAarch64 [ System ])));
> +      strictDeps = true;

```suggestion
      nativeBuildInputs = [ pkg-config ];

      buildInputs = [ openssl zlib git ]
        ++ lib.optionals stdenv.isDarwin ([ IOKit Security CoreFoundation AppKit ]
          ++ lib.optionals stdenv.isAarch64 [ System ]);

      strictDeps = true;
```
Please inherit the frameworks in all-packages and remove darwin from inputs.
