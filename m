From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: add extraPackages option
Date: Fri, 26 May 2023 09:37:31 +0000
Message-ID: <230109.rc1206501757@nixpkgs.nixlore.dev>
In-Reply-To: <230109.rc1205933164@nixpkgs.nixlore.dev>
References: <230109@nixpkgs.nixlore.dev> <230109.rc1205933164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230109#discussion_r1206501757
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -158,6 +158,15 @@ in
> [...]
>      };
> +
> +    extraPackages = mkOption {
> +      type = types.listOf types.package;
> +      default = [ ];
> +      example = literalExpression "with pkgs; [ crio gnutar gzip ]";
> +      description = lib.mdDoc ''
> +        Extra packages to add to PATH for the docker daemon process.

criu uses them when making a checkpoint. Looks like it is to save tmpfs: https://github.com/checkpoint-restore/criu/blob/fbe26923e85d7759e44666733a54c5ab951e8aa6/criu/filesystems.c#L420

I didn't discover it by reading docs or source code, I just tried to create/restore checkpoints (without gnutar and gzip in path) and followed the errors.
