From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cntlm: add types
Date: Tue, 26 Jan 2021 19:55:44 +0000
Message-ID: <110875.rc564791671@nixpkgs.nixlore.dev>
In-Reply-To: <110875.patch.de2ff917d079@nixpkgs.nixlore.dev>
References: <110875@nixpkgs.nixlore.dev> <110875.patch.de2ff917d079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110875#discussion_r564791671
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cntlm.nix b/nixos/modules/services/networking/cntlm.nix
> @@ -75,11 +78,13 @@ in
> [...]
>        default = [];
> +      type = types.listOf types.str;
>        example = [ "*.example.com" "example.com" ];
>      };
>  
>      port = mkOption {
>        default = [3128];
> +      type = types.int;

```suggestion
      type = types.listOf types.port;
```
1. looks like it needs to be a list
2. `types.port` exists and is more specific
