From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.apollographql.vscode-apollo: init at 1.19.9
Date: Fri, 07 Jan 2022 18:10:55 +0000
Message-ID: <153731.rc780439659@nixpkgs.nixlore.dev>
In-Reply-To: <153731.rc779589653@nixpkgs.nixlore.dev>
References: <153731@nixpkgs.nixlore.dev> <153731.rc779589653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153731#discussion_r780439659
X-GitHub-Login: ratsclub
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

I mostly do what @bobby285271 said: `sha256 = lib.fakeSha256` and try to build. However, something to keep in mind is to change the version attribute when you update the extension, sometimes I forget about it and wonder why it didn't work :smile:
