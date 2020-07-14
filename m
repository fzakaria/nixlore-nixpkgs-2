From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Tue, 14 Jul 2020 20:34:54 +0000
Message-ID: <92936.rc454628056@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc453306828@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc453306828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r454628056
X-GitHub-Login: philandstuff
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

I applied this patch, exactly as in your message, on top of d883cfad, but I still got the same problem.

I've found the issue: my configuation.nix doesn't set `programs.gnupg.agent.enable` or `programs.gnupg.agent.pinentryFlavor`.  The gnupg mkDefault is only evaluated if `programs.gnupg.agent.enable` is true; which means you can only get the useful defaulting behaviour if you choose to run the gpg-agent.

It would be possible, but not easy, to edit the gnupg module to always apply the `mkDefault`, but I'm not sure it's the right solution for us here.

I don't like the current copypaste solution but I don't think we've found anything better quite yet. Maybe we could extract a separate `pinentry` module, which just does the defaulting behaviour, and reference it from `gnupg` and `yubikey-agent`?
