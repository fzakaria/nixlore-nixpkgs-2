From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 09:35:05 +0000
Message-ID: <223749.rc1152996806@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.a727a3d6769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1152996806
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
> @@ -0,0 +1,149 @@
> +{ lib, config, pkgs, ... }:
> +with lib;
> +let
> +  cfg = config.services.wgautomesh;
> +  gossipSecretFile = "/var/lib/wgautomesh/gossip_secret";

IIUC, this file is generated and placed to the right place **before** wgautomesh service starts.

If so, I suggest using systemd's `LoadCredential` for it.  Here [is][exp1] [an][exp2] [example][exp3].

If `wgautomesh` cannot have environment variable in a file path in its config file, such as `gossip_secret_file = 
 $CREDENTIALS_DIRECTORY/gossip_secret`, then you need to do one of these things:
- substitute the environment variable `CREDENTIALS_DIRECTORY` with its value in `ExecStartPre` using [`envsubst`][sub-example]
- support environment variables in `wgautomesh` (since you are the author)

[exp1]: https://github.com/NixOS/nixpkgs/blob/f89354c12f9824c764036887d0fef905c26a81af/nixos/modules/services/matrix/dendrite.nix#L75-L86
[exp2]: https://github.com/NixOS/nixpkgs/blob/f89354c12f9824c764036887d0fef905c26a81af/nixos/modules/services/matrix/dendrite.nix#L290
[exp3]: https://github.com/NixOS/nixpkgs/blob/f89354c12f9824c764036887d0fef905c26a81af/nixos/modules/services/matrix/dendrite.nix#L100-L113
[sub-example]: https://github.com/NixOS/nixpkgs/blob/f89354c12f9824c764036887d0fef905c26a81af/nixos/modules/services/matrix/dendrite.nix#L291-L295
