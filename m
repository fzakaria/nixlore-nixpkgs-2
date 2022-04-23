From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 23 Apr 2022 18:47:51 +0000
Message-ID: <169966.rc857009470@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc856979221@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc856979221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r857009470
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-host.nix b/nixos/modules/virtualisation/vmware-host.nix
> @@ -0,0 +1,191 @@
> [...]
> +    environment.etc."vmware/config".text = ''
> +    ${builtins.readFile "${cfg.package}/etc/vmware/config"}
> +    ${cfg.extraConfig}
> +    '';
> +
> +    environment.etc."vmware/bootstrap".source = "${cfg.package}/etc/vmware/bootstrap";
> +    environment.etc."vmware/icu".source = "${cfg.package}/etc/vmware/icu";
> +    environment.etc."vmware-installer".source = "${cfg.package}/etc/vmware-installer";

Looking at code this occurs if vmmon, vmnet kernel modules are not found, try using module's enable option and restart to load them. 

`vmware-modconfig` is broken binary for non-FHS, yet it's avoidable so maybe i should replace it with dummy file that prompts user to restart?
