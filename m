From: "bfcns" <bfcns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opensnitch missing system-fw.json file
Date: Wed, 20 Sep 2023 11:09:38 +0000
Message-ID: <256290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256290
X-GitHub-Login: bfcns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Opensnitch requires system-fw.json file to be placed under /etc/opensnitchd/system-fw.json to be able to enable its System rules/Firewall settings to be active and changeable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to OpenSnitch Statistics
2. Click to the button on the left navigation window just right of Rules/System Rules.
3. You cannot change the firewall settings there.
4. Also the service complains about it.

### Expected behavior
Being able to access that windows' setting.

### Screenshots
These screenshot shows the corrected version of the window.
![Screenshot_20230920_065719](https://github.com/NixOS/nixpkgs/assets/2163884/95848d8e-124c-44e5-8297-59c39d19da16)
![Screenshot_20230920_065650](https://github.com/NixOS/nixpkgs/assets/2163884/1d5c9903-c5f9-439e-a944-ab351af705a3)

### Additional context
Can be solved temporarily with the nixos config below (the file can be found in opensnitch github repo):
```
  environment.etc."/opensnitchd/system-fw.json" = {
    enable = true;
    source = "/etc/nixos/.nixos/.files/asuspc/system-fw.json";
    target = "opensnitchd/system-fw.json";
  };
```
### Notify maintainers

@onny @ncfavier @happysalada @pennae @raboof @r-ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.3, NixOS, 23.11 (Tapir), 23.11.20230917.970a59b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256290
