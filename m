From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Wed, 11 May 2022 18:26:15 +0000
Message-ID: <158793.rc870625646@nixpkgs.nixlore.dev>
In-Reply-To: <158793.rc870115261@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.rc870115261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r870625646
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,66 @@
> [...]
> +      etc = lib.attrsets.mapAttrs' (name: tcfg: nameValuePair "keyd/${name}.conf" { text = tcfg.text; }) cfg.configuration;
> +      systemPackages = [ cfg.package ];
> +    };
> +
> +    systemd.services.keyd = {
> +      description = "key remapping daemon";
> +      wantedBy = [ "sysinit.target" ];
> +      requires = [ "local-fs.target" ];

It doesn't from what I can see? https://github.com/rvaiya/keyd/blob/master/keyd.service, Correct me if I am mistaken though
