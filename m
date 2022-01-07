From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.apollographql.vscode-apollo: init at 1.19.9
Date: Fri, 07 Jan 2022 02:51:45 +0000
Message-ID: <153731.rc779995905@nixpkgs.nixlore.dev>
In-Reply-To: <153731.rc779589653@nixpkgs.nixlore.dev>
References: <153731@nixpkgs.nixlore.dev> <153731.rc779589653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153731#discussion_r779995905
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -144,6 +144,23 @@ let
> [...]
>        };
>  
> +      apollographql.vscode-apollo = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscode-apollo";
> +          publisher = "apollographql";
> +          version = "1.19.9";
> +          sha256 = "sha256-iJpzNKcuQrfq4Z0LXuadt6OKXelBbDQg/vuc7NJ2I5o=";

[TOFU](https://en.wikipedia.org/wiki/Trust_on_first_use) I think, that is to supply the fixed-output derivation with a probably-wrong output hash, and force the build to fail with a hash mismatch error, which contains in its error message the actual output hash. You may use tools like [nix-prefetch](https://github.com/msteen/nix-prefetch) and [nix-universal-prefetch](https://github.com/samueldr/nix-universal-prefetch) to do this.
