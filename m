From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Thu, 27 Jul 2023 00:45:14 +0000
Message-ID: <245511.rc1275614829@nixpkgs.nixlore.dev>
In-Reply-To: <245511.rc1275600995@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.rc1275600995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r1275614829
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fwenv.nix b/nixos/modules/hardware/fwenv.nix
> @@ -0,0 +1,65 @@
> [...]
> +      default = null;
> +      description = lib.mdDoc "Flash sector size.";
> +    };
> +    numsec = lib.mkOption {
> +      type = with lib.types; nullOr ints.positive;
> +      default = null;
> +      description = lib.mdDoc "Number of sectors";
> +    };

```
~ $  nix repl
Welcome to Nix 2.15.1. Type :? for help.

nix-repl> 0x1234
error: undefined variable 'x1234'
```

Yeah :/. About the confusing error: it behaves like a function call, since AFAICT without diving in how it parses, this would make two distinct tokens, and try to do a function call of `0 x1234`, `x1234` being a variable name that isn't defined here.

Corroborated by:

```
nix-repl> x1234 = "1"
nix-repl> 0x1234
error: attempt to call something which is not a function but an integer
```
