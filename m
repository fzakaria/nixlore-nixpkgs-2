From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tezos-node: init at 11.1
Date: Thu, 28 Oct 2021 13:50:32 +0000
Message-ID: <143320.rc738411872@nixpkgs.nixlore.dev>
In-Reply-To: <143320.rc738176573@nixpkgs.nixlore.dev>
References: <143320@nixpkgs.nixlore.dev> <143320.rc738176573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143320#discussion_r738411872
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/tezos/node.nix b/nixos/modules/services/blockchain/tezos/node.nix
> @@ -0,0 +1,133 @@
> [...]
> +    merge = loc: defs:
> +      throwForRequired loc (foldRecursiveUpdateDefinitions defs) // {
> +        __toString = c:
> +          builtins.toFile "config.json"
> +          (builtins.toJSON (builtins.removeAttrs c [ "__toString" ]));
> +      };
> +    emptyValue = { value = { __toString = _: "{}"; }; };
> +  };

Added in all the helpers with a comment a bout where it's from and which license it's under
