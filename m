From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: Add `openFirewall` option
Date: Tue, 19 Oct 2021 08:03:54 +0000
Message-ID: <141861.rc731598079@nixpkgs.nixlore.dev>
In-Reply-To: <141861.rc730410875@nixpkgs.nixlore.dev>
References: <141861@nixpkgs.nixlore.dev> <141861.rc730410875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141861#discussion_r731598079
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -94,6 +94,14 @@ in
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

This stuff seems to be missing now in `config`:
```
..... mkIf .....
            networking.firewall.allowedTCPPorts = [ 139 445 ];
            networking.firewall.allowedUDPPorts = [ 137 138 ];
```
