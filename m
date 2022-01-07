From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.apollographql.vscode-apollo: init at 1.19.9
Date: Fri, 07 Jan 2022 08:22:33 +0000
Message-ID: <153731.rc780095202@nixpkgs.nixlore.dev>
In-Reply-To: <153731.rc779589653@nixpkgs.nixlore.dev>
References: <153731@nixpkgs.nixlore.dev> <153731.rc779589653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153731#discussion_r780095202
X-GitHub-Login: datafoo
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

Here is how I did it after understanding that I had to base64 encode the SHA256 in binary form (not base64 the hex representation of the SHA256).

1. Go on https://marketplace.visualstudio.com/items?itemName=apollographql.vscode-apollo
2. Download the extension by clicking the "Download Extension" link (cannot get the url of the resource since the ling is not a HTML `<a>` element)
3. Run `sha256sum apollographql.vscode-apollo-1.19.9.vsix | cut -f1 -d\ | xxd -r -p | base64 | awk '{print "sha256-" $0}'`

As indicated in 2, the resource URL is not available so I do not see how to use the `nix-prefetch`.

Perhaps the existing vscode-extensions maintainers (@ratsclub @ImGabe @SuperSandro2000) could indicate how they generate the `sha256` value? And why they use the type of `sha256` value starting with "sha256-" as opposed to the type of hash found in https://github.com/NixOS/nixpkgs/blob/ff32943261542f1d47c3f4e09abeb0a3b7d9adb4/pkgs/misc/vscode-extensions/default.nix#L550 for example?
