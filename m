From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager doesn't start up automatically when NetworkManager-wait-online is disabled
Date: Tue, 12 Jul 2022 14:33:07 +0000
Message-ID: <181237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181237
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The NetworkManager service doesn't start automatically.
I need to manually start it  each time with: `sudo systemctl start NetworkManager.service`
### Additional context
I can see this in my system journal:
```
Jul 12 16:16:18 nixos-wlaptop systemd[1]: Reached target Network.
Jul 12 16:16:18 nixos-wlaptop systemd[1]: Started Network Manager.
Jul 12 16:16:18 nixos-wlaptop systemd[1]: Started Network Manager Script Dispatcher Service.
Jul 12 16:16:18 nixos-wlaptop systemd[1]: network-local-commands.service: Job network-local-commands.service/start failed with result 'dependency'.
Jul 12 16:16:18 nixos-wlaptop systemd[1]: Dependency failed for Extra networking commands..
Jul 12 16:16:18 nixos-wlaptop systemd[1]: network-local-commands.service: Bound to unit network-setup.service, but unit isn't active.
Jul 12 16:16:18 nixos-wlaptop systemd[1]: Starting Network Manager...
Jul 12 16:16:18 nixos-wlaptop systemd[1]: Starting Network Manager Script Dispatcher Service...
Jul 12 16:16:18 nixos-wlaptop systemd[1]: Reached target All Network Interfaces (deprecated).
```
I am using sway, and I have `networking.networkmanager.enable = true;` in my configuration.nix.
I have also disabled: ` systemd.services.NetworkManager-wait-online.enable = false;` for a faster boot.
### Notify maintainers
 @jtojnar @domenkozar @obadz @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11pre390948.5f43d8b088d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"home-manager, nixos"`
 - channels(quantmint): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181237
