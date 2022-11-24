From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] go-ethereum service: Added option to enable IPC
Date: Thu, 24 Nov 2022 14:38:37 +0000
Message-ID: <202679.rc1031583226@nixpkgs.nixlore.dev>
In-Reply-To: <202679.r1193261643@nixpkgs.nixlore.dev>
References: <202679@nixpkgs.nixlore.dev> <202679.r1193261643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202679#discussion_r1031583226
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/geth.nix b/nixos/modules/services/blockchain/ethereum/geth.nix
> @@ -190,7 +199,11 @@ in
> [...]
>          ${cfg.package}/bin/geth \
>            --nousb \
> -          --ipcdisable \
> +          ${
> +            if cfg.ipc.enable
> +            then ''--ipcpath ${cfg.ipc.path}''
> +            else "--ipcdisable"
> +          }\

Keep it as one line. Also, you'll need a space before that slash at the end.
