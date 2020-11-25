From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: fix aliases
Date: Wed, 25 Nov 2020 20:43:24 +0000
Message-ID: <104796.rc530633395@nixpkgs.nixlore.dev>
In-Reply-To: <104796.rc530524546@nixpkgs.nixlore.dev>
References: <104796@nixpkgs.nixlore.dev> <104796.rc530524546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104796#discussion_r530633395
X-GitHub-Login: jonringer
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

> * If all ms-vscode extensions are dropped, the aliases need to be changed, because super.ms-vscode does not exist anymore. Right?
> 
> * If then a ms-vscode extension is added again, it is not there until the aliases overlay is adjusted again.

This shouldn't be too much of an issue, because this is all co-located within the same file. The more elegant implementation is in the other PR, but it might be "controversial" to add a recursiveExtends function.
