From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: move underscore-prefixed extension identifiers to quoted ones
Date: Mon, 23 Jan 2023 09:36:03 +0000
Message-ID: <191229.rc1083824270@nixpkgs.nixlore.dev>
In-Reply-To: <191229.patch.1f3df0b8f165@nixpkgs.nixlore.dev>
References: <191229@nixpkgs.nixlore.dev> <191229.patch.1f3df0b8f165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191229#discussion_r1083824270
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2750,7 +2754,7 @@ let
>            license = lib.licenses.mit;
>          };
>        };
> -    };
> +    });
>  
>    aliases = self: super: {
>      # aliases

@schuelermine  Sandro probably means

```suggestion
    # aliases
    _1Password = lib.trace ''_1Password has been replaced with "1Password"'' self."1Password";
    _2gua = lib.trace ''_2gua has been replaced with "2gua"'' self."2gua";
    _4ops = lib.trace ''_4ops has been replaced with "4ops"'' self."4ops";
```

and remove the new alias section at line 33-37.
