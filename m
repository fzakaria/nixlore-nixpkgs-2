From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sun, 24 Apr 2022 06:13:30 +0000
Message-ID: <169966.rc857072128@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc856979221@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc856979221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r857072128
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

vmware-modconfig now only displays dialog to restart, it's originally used to display kernel modules compile dialog but it's useless for NixOS anyway
