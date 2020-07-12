From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 11:53:31 +0000
Message-ID: <92936.rc453306828@nixpkgs.nixlore.dev>
In-Reply-To: <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453306828
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
> @@ -0,0 +1,88 @@
> [...]
> +    services.yubikey-agent.pinentryFlavor = mkDefault defaultPinentryFlavor;
> +
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +
> +    # This overrides the systemd user unit shipped with the
> +    # yubikey-agent package
> +    systemd.user.services.yubikey-agent = mkIf (cfg.pinentryFlavor != null) {

```suggestion
    systemd.user.services.yubikey-agent = mkIf (config.programs.gnupg.agent.pinentryFlavor != null) {
```
