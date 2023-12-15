From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add variant to not set ForwardX11
Date: Fri, 15 Dec 2023 00:39:34 +0000
Message-ID: <253147.rc1427437588@nixpkgs.nixlore.dev>
In-Reply-To: <253147.patch.88946fe4d808@nixpkgs.nixlore.dev>
References: <253147@nixpkgs.nixlore.dev> <253147.patch.88946fe4d808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253147#discussion_r1427437588
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -52,7 +50,7 @@ in
>        };
>  
>        forwardX11 = mkOption {
> -        type = types.bool;
> +        type = with lib.types; nullOr bool;
>          default = false;
>          description = lib.mdDoc ''
>            Whether to request X11 forwarding on outgoing connections by default.

Please document/discuss the `null` behavior on in the description
