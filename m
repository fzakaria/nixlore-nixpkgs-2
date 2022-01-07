From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.apollographql.vscode-apollo: init at 1.19.9
Date: Fri, 07 Jan 2022 10:04:40 +0000
Message-ID: <153731.rc780156758@nixpkgs.nixlore.dev>
In-Reply-To: <153731.rc779589653@nixpkgs.nixlore.dev>
References: <153731@nixpkgs.nixlore.dev> <153731.rc779589653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153731#discussion_r780156758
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

SRI representation is the default for Nix 2.4 (or later) I think, but actually all kinds of encodings are accepted, you may check https://nixos.wiki/wiki/Nix_Hash for details.

Actually the url is https://apollographql.gallery.vsassets.io/_apis/public/gallery/publisher/apollographql/extension/vscode-apollo/1.19.9/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage.

And also you can also just fill sha256 with lib.fakeSha256 (`0000000000000000000000000000000000000000000000000000`) and try to build the extension with `nix-build -A vscode-extensions.apollographql.vscode-apollo` then copy the correct hash from the error.
