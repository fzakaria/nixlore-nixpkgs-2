From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnucash needs dconf
Date: Mon, 11 Apr 2022 01:58:44 +0000
Message-ID: <168205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168205
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gnucash needs `dconf`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install package `gnucash` using `configuration.nix`:  `environment.systemPackages = with pkgs; [ gnucash ];`
2. Run gnucash from terminal, click on `Edit->Preferences`. Try to change any setting.
3. The settings do not change, and the terminal shows repeated error messages: `failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files`

### Expected behavior
Can change Gnucash settings

### Additional context
The problem can be fixed by adding `programs.dconf.enable = true;` to the configuration.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre367991.42948b30067`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"home-manager, nixos"`
 - channels(philipp): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168205
