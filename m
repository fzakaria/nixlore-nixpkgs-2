From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Wed, 28 Apr 2021 06:24:38 +0000
Message-ID: <120965.rc621849786@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc621843424@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc621843424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r621849786
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -1,26 +1,137 @@
> [...]
> +    # Containers should be light-weight, so start sshd on demand.
> +    services.openssh.enable = mkDefault true;
> +    services.openssh.startWhenNeeded = mkDefault true;
>  
> -  # Allow ssh connections
> -  networking.firewall.allowedTCPPorts = [ 22 ];
> +    # Allow ssh connections
> +    services.openssh.openFirewall = mkDefault true;

Not sure. previously it was having allowedTCPPorts here, so I switched that over to openFirewall.
