From: "kinnison" <kinnison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update vscode python
Date: Sat, 08 May 2021 16:53:17 +0000
Message-ID: <121072.rc628771958@nixpkgs.nixlore.dev>
In-Reply-To: <121072.rc628768072@nixpkgs.nixlore.dev>
References: <121072@nixpkgs.nixlore.dev> <121072.rc628768072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121072#discussion_r628771958
X-GitHub-Login: kinnison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -718,6 +724,18 @@ let
>          };
>        };
>  
> +      ms-toolsai.jupyter = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "jupyter";
> +          publisher = "ms-toolsai";
> +          version = "2021.5.745244803";

The Python extension does not seem to want me to update to 2021.6.*  If I force the matter then the 2021.6.* extension does not load in vscode non-insiders-edition which suggests that it's not ready for use outside of insiders for now.  On a non-nixos code install where I let vscode manage its extensions itself, it sticks to 2021.5.*  Indeed if I ask my vscode install on my Debian system to "Install other versions" of jupyter, it doesn't offer the 2021.6.* series at all.
