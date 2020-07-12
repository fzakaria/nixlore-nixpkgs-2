From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 12 Jul 2020 19:07:18 +0000
Message-ID: <89572.rc453352072@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc453340523@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc453340523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r453352072
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,116 @@ let
> [...]
> +  };
> +
> +  yesOrNo = v: if v then "yes" else "no";
> +
> +  toOption = n: v: "${toString n}: ${v}";
> +
> +  toConf = n: v:
> +    if builtins.isFloat v then (toOption n (toString v))

This will most likely produce strings with exceedingly long precision but should be ok. To avoid this `builtins.toJSON` could be used instead. See
```
nix-repl> toString 0.3        
"0.300000"

nix-repl> builtins.toJSON 0.3
"0.3"
```
