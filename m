From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Thu, 28 Jul 2022 20:03:06 +0000
Message-ID: <182807.rc932622265@nixpkgs.nixlore.dev>
In-Reply-To: <182807.patch.569edff2523a@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.patch.569edff2523a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r932622265
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -13,6 +13,17 @@ rec {
> [...]
> +    isPower64BeElfv2 = {
> +      cpu = {
> +        family = "power";
> +        bits = 64;
> +        significantByte = significantBytes.bigEndian;
> +      };
> +      abi = { abi = "elfv2";};
> +    };

> It also adds a convenience `isPower64BeElfv2` function, since a few downstream packages needs patches for this specific case.

`inspect.nix` is pretty crowded already; can they use `with stdenv.hostPlatform; isPower64 && isBigEndian && isAbiElfv2`?

```suggestion
    isAbiElfv2        = [ { abi = { abi = "elfv2"; }; }
                          { abi = { abi = "musl";  }; cpu = { family = "power"; bits = 64; }; } ];
```
