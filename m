From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] go-ethereum service: Added option to enable IPC
Date: Thu, 24 Nov 2022 16:41:26 +0000
Message-ID: <202679.rc1031698359@nixpkgs.nixlore.dev>
In-Reply-To: <202679.rc1031585363@nixpkgs.nixlore.dev>
References: <202679@nixpkgs.nixlore.dev> <202679.rc1031585363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202679#discussion_r1031698359
X-GitHub-Login: wanderer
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

Thank for the review. I tried using types.path and setting the default to `null`.  But I got the following error when testing. 
```
│error: A definition for option `services.geth.test.ipc.path' is not of type `path'. Definition values: geth.nix: null
```
Also it looks like [`types.path`](https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L482) doesn't allow relative paths. When Geth is given a relative path for ipcPath, it uses dataDir as root, which can be convenient.
