From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Tue, 26 Apr 2022 14:36:32 +0000
Message-ID: <169966.rc858794583@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc856979221@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc856979221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r858794583
X-GitHub-Login: WolfangAukang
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

That makes sense. I was just running it from `nixpkgs-review`, so I haven't set the modules to check the thing. I might be able to test it later today.
