From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Tue, 24 Jan 2023 15:13:57 +0000
Message-ID: <209192.rc1085469733@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1085419614@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1085419614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1085469733
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,231 @@
> [...]
> +    # Translation from $out/lib/systemd/system/cockpit-motd.service
> +    # This part basically implements a motd state machine:
> +    # - If cockpit.socket is enabled then /run/cockpit/motd points to /run/cockpit/active.motd
> +    # - If cockpit.socket is disabled then /run/cockpit/motd points to /run/cockpit/inactive.motd
> +    # - As cockpit.socket is disabled by default, /run/cockpit/motd points to /run/cockpit/inactive.motd
> +    # /run/cockpit/active.motd is generated dynamically by cockpit-motd.service
> +    systemd.services."cockpit-motd" = {
> +      path = with pkgs; [ gnused nettools ];

Yes

```
nix repl
:lf github:lucasew/nixcfg
nixosConfigurations.riverwood.config.systemd.services.cockpit-motd.path
```

returned

```
[ «derivation /nix/store/j6lfncr1mvyxd533h4b89rl657hqir2r-gnused-4.8.drv» «derivation /nix/store/mrl17vi683ama345x5ybh2v2648h0xfb-net-tools-2.10.drv» «derivation /nix/store/if6l4dn87gjjcc2c0nals86si20rlhgj-coreutils-9.1.drv» «derivation /nix/store/8zxiwykib8c90nh7yll877lzrd2a1wav-findutils-4.9.0.drv» «derivation /nix/store/gly2kgiwllgjwyvrlyy59yp3lvwkrfqc-gnugrep-3.7.drv» «derivation /nix/store/j6lfncr1mvyxd533h4b89rl657hqir2r-gnused-4.8.drv» «derivation /nix/store/3812wcjnj8vvs4lxvx22l9baf7vs7f57-systemd-251.7.drv» ]
```

gnused was appearing twice so yes.
