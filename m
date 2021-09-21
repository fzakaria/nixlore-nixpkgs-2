From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/htop: add module
Date: Tue, 21 Sep 2021 15:38:40 +0000
Message-ID: <138811.rc713168080@nixpkgs.nixlore.dev>
In-Reply-To: <138811.patch.a425421e28e3@nixpkgs.nixlore.dev>
References: <138811@nixpkgs.nixlore.dev> <138811.patch.a425421e28e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138811#discussion_r713168080
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/htop.nix b/nixos/modules/programs/htop.nix
> @@ -0,0 +1,58 @@
> [...]
> +        The htop package that should be used.
> +      '';
> +    };
> +
> +    enable = mkEnableOption "htop process monitor";
> +
> +    config = mkOption {
> +      type = with types; attrsOf (oneOf [ str int bool (attrsOf (oneOf [ str int bool ])) ]);

should this be
```suggestion
      type = with types; attrsOf (oneOf [ str int bool (listOf (oneOf [ str int bool ])) ]);
```
