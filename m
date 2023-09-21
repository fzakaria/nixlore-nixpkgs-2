From: "genebean" <genebean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-terminal ignores configuration files, discards gui settings
Date: Thu, 21 Sep 2023 02:14:18 +0000
Message-ID: <256428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256428
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
xfce4-terminal discards any change made to its settings/preference app (reopening shows everything reset). None of the locations that [the upstream docs](https://docs.xfce.org/apps/xfce4-terminal/advanced) say should be used for a settings file seem to have one and the default location under .config is ignored. The result is that it seems it is impossible to customize the application. 

### Steps To Reproduce

#### GUI only
Steps to reproduce the behavior:
1. Install xfce4-terminal 
2. Open settings dialog
3. Change something 
4. Close dialogue 
5. Observe the setting change does not take effect 
6. Open dialogue 
7. See your change reverted

#### text based 
1. Place a configuration file at ~/.config/xfce4/terminal/terminalrc
2. Open the app
3. Observe that your settings are ignored 
4. Open preferences
5. Observe the settings in your config are not reflected in the dialogue 

### Expected behavior

I expect the preferences dialogue to be usable and I expect the terminalrc file to be honored 

### Additional context

I posted about this at https://discourse.nixos.org/t/unable-to-change-settings-in-xfce4-terminal/33084 and on Mastodon. The latter resulted in another user confirming the issue. 

### Notify maintainers

@Artturin @muscaln @romildo 

### Metadata

```console
╔ ☕  rainbow-planet ~
╚ᐅ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230911.bb446a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256428
