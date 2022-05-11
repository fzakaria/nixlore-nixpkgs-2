From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Wed, 11 May 2022 10:03:44 +0000
Message-ID: <158793.rc870115261@nixpkgs.nixlore.dev>
In-Reply-To: <158793.r969032307@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.r969032307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r870115261
X-GitHub-Login: aanderse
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

Why does this differ from the service upstream provides?
