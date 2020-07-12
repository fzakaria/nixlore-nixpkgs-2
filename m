From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 11:54:10 +0000
Message-ID: <92936.rc453306878@nixpkgs.nixlore.dev>
In-Reply-To: <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453306878
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
> @@ -0,0 +1,88 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +
> +    # This overrides the systemd user unit shipped with the
> +    # yubikey-agent package
> +    systemd.user.services.yubikey-agent = mkIf (cfg.pinentryFlavor != null) {
> +      serviceConfig.ExecStart = [ "" ''
> +        /bin/sh -c 'export PATH=${pkgs.pinentry.${cfg.pinentryFlavor}}/bin:$PATH; ${cfg.package}/bin/yubikey-agent -l %t/yubikey-agent/yubikey-agent.sock'

```suggestion
        /bin/sh -c 'export PATH=${pkgs.pinentry.${config.programs.gnupg.agent.pinentryFlavor}/bin:$PATH; ${cfg.package}/bin/yubikey-agent -l %t/yubikey-agent/yubikey-agent.sock'
```
