From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mini-graph-card: init at v0.9.3; mini-media-player: init at v1.8.1
Date: Fri, 29 May 2020 00:25:33 +0000
Message-ID: <89136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89136
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gauging interest for integrating Home-Assistant custom lovelace modules, that are widely used within the hass community.

- https://github.com/kalkih/mini-graph-card
- https://github.com/kalkih/mini-media-player

I'm currently installing them into home-assistant like this, something that could very well be abstracted away into a module option (thinking `services.home-assistant.lovelaceModules`) instead.
```nix
{
  # Custom Lovelace Modules
  systemd.tmpfiles.rules = [
    "d /var/lib/hass/www 0755 hass hass"
    "L /var/lib/hass/www/mini-graph-card.js - - - - ${pkgs.callPackage ./packages/mini-graph-card {}}/mini-graph-card-bundle.js"
    "L /var/lib/hass/www/mini-media-player.js - - - - ${pkgs.callPackage ./packages/mini-media-player {}}/mini-media-player-bundle.js"
  ];

  services.home-assistant.lovelaceConfig = {
    resources = [
      { url = "local/mini-graph-card-bundle.js";
        type = "module"; }
      { url = "local/mini-media-player-bundle.js";
        type = "module"; }
    ];
  };
}
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CCing @dotlambda @globin @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89136
base-commit: af7709afc749ec8e98ba807cce8c4004f51489b9
