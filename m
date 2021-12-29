From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.matklad.rust-analyzer: fix on Darwin
Date: Wed, 29 Dec 2021 10:21:01 +0000
Message-ID: <151608.rc776253323@nixpkgs.nixlore.dev>
In-Reply-To: <151608.patch.ca8b616925e3@nixpkgs.nixlore.dev>
References: <151608@nixpkgs.nixlore.dev> <151608.patch.ca8b616925e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151608#discussion_r776253323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
> @@ -37,9 +39,15 @@ let
> [...]
> +      esbuild
>        # Required by `keytar`, which is a dependency of `vsce`.
> -      pkg-config libsecret
> +      pkg-config
> +      libsecret
> +    ] ++ lib.optional stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.AppKit

```suggestion      
      AppKit
      Security
```
and add those to inputs and inherit the frameworks in the top-level call.
