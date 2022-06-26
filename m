From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-camo: init
Date: Sun, 26 Jun 2022 16:24:03 +0000
Message-ID: <179034.rc906842177@nixpkgs.nixlore.dev>
In-Reply-To: <179034.patch.2eed715fbfd0@nixpkgs.nixlore.dev>
References: <179034@nixpkgs.nixlore.dev> <179034.patch.2eed715fbfd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179034#discussion_r906842177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-camo.nix b/nixos/modules/services/networking/go-camo.nix
> @@ -0,0 +1,60 @@
> [...]
> +    systemd.services.go-camo = {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.ExecStart = "${pkgs.go-camo}/bin/go-camo ${cfg.addressPort} ${cfg.key} ${cfg.sslListen} ${cfg.sslKey} ${cfg.sslCert} ${cfg.extraOptions}";
> +      serviceConfig.NoNewPrivileges = true;
> +      serviceConfig.ProtectSystem = "strict";
> +      serviceConfig.DynamicUser = true;
> +      serviceConfig.User = "gocamo";
> +      serviceConfig.Group = "gocamo";

```suggestion
      serviceConfig = {
        ExecStart = "${pkgs.go-camo}/bin/go-camo ${cfg.addressPort} ${cfg.key} ${cfg.sslListen} ${cfg.sslKey} ${cfg.sslCert} ${cfg.extraOptions}";
        NoNewPrivileges = true;
        ProtectSystem = "strict";
        DynamicUser = true;
        User = "gocamo";
        Group = "gocamo";
      };
```
less repetition
