From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 02 Oct 2022 08:35:46 +0000
Message-ID: <193757.rc985201969@nixpkgs.nixlore.dev>
In-Reply-To: <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev> <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#discussion_r985201969
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -346,26 +343,65 @@ in
> [...]
> -        description = lib.mdDoc ''
> -          Specifies whether sshd(8) should look up the remote host name, and to check that the resolved host name for
> -          the remote IP address maps back to the very same IP address.
> -          If this option is set to no (the default) then only addresses and not host names may be used in
> -          ~/.ssh/authorized_keys from and sshd_config Match Host directives.
> -        '';
> +      settings = mkOption {
> +        default = {

I think the type should set the defaults. The default of UseDns is set otherwise at different positions.
