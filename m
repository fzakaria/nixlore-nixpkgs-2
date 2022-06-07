From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subversion: enable darwin keychain support
Date: Tue, 07 Jun 2022 22:45:22 +0000
Message-ID: <176730.rc891767851@nixpkgs.nixlore.dev>
In-Reply-To: <176730.patch.668e602ad109@nixpkgs.nixlore.dev>
References: <176730@nixpkgs.nixlore.dev> <176730.patch.668e602ad109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176730#discussion_r891767851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
> @@ -38,7 +38,8 @@ let
>        ++ lib.optional httpSupport serf
>        ++ lib.optionals pythonBindings [ python3 py3c ]
>        ++ lib.optional perlBindings perl
> -      ++ lib.optional saslSupport sasl;
> +      ++ lib.optional saslSupport sasl
> +      ++ lib.optional stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [ CoreServices Security ]);

```suggestion
      ++ lib.optional stdenv.hostPlatform.isDarwin [ CoreServices Security ];
```
Please inherit them from top-level.
