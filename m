From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] go-ethereum service: Added option to enable IPC
Date: Wed, 08 Mar 2023 11:19:06 +0000
Message-ID: <202679.rc1129280070@nixpkgs.nixlore.dev>
In-Reply-To: <202679.rc1031585363@nixpkgs.nixlore.dev>
References: <202679@nixpkgs.nixlore.dev> <202679.rc1031585363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202679#discussion_r1129280070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -17,6 +17,15 @@ let
>          description = lib.mdDoc "Port number Go Ethereum will be listening on, both TCP and UDP.";
>        };
>  
> +      ipc = {
> +        enable = lib.mkEnableOption (lib.mdDoc "Enables the IPC-RCP server");
> +        path = mkOption {
> +          type = types.str;

```suggestion
          type = types.nullOr types.str;
```
types.path only works for absolute paths that are present at evaluation time. using type.str is fine here
