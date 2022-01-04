From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.matklad.rust-analyzer: fix on Darwin
Date: Tue, 04 Jan 2022 02:20:03 +0000
Message-ID: <151608.rc777790941@nixpkgs.nixlore.dev>
In-Reply-To: <151608.rc776253323@nixpkgs.nixlore.dev>
References: <151608@nixpkgs.nixlore.dev> <151608.rc776253323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151608#discussion_r777790941
X-GitHub-Login: kubukoz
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

Not 100% sure I did what you meant, please take a look :)
