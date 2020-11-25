From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: fix aliases
Date: Wed, 25 Nov 2020 17:08:07 +0000
Message-ID: <104796.rc530526612@nixpkgs.nixlore.dev>
In-Reply-To: <104796.rc530524546@nixpkgs.nixlore.dev>
References: <104796@nixpkgs.nixlore.dev> <104796.rc530524546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104796#discussion_r530526612
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -245,11 +245,19 @@ let
> [...]
> +    };
> +
> +    aliases = self: super: {
>        # aliases
> -      ms-vscode.Go = golang.Go;
> -    }
> -  );
> +      ms-vscode = lib.recursiveUpdate super.ms-vscode { inherit (super.golang) Go; };

Ah, you did exactly that in the other PR.
