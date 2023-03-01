From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkd-dispatcher does not work due to incorrect permissions
Date: Wed, 01 Mar 2023 03:48:03 +0000
Message-ID: <218930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218930
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`networkd-dispatcher` refuses to work since it requires the directories containing the scripts to have mode 755, but the nixos module creates them with mode 750.

### Steps To Reproduce
Steps to reproduce the behavior:
1.
 ```
services.networkd-dispatcher = {
  enable = true;
  scriptDir = "/etc/networkd-dispatcher";
};
environment.etc = {
  "networkd-dispatcher/configured.d/test".source =
    pkgs.writeShellScript "echo I WAS RUN > /tmp/test";
 };
  ```
2. (re)-configure an interface (for example by unplugging and replugging a network cable)
2. Observe something like `Mar 01 04:24:49 pumpkin networkd-dispatcher[1636325]: ERROR:invalid permissions on /etc/networkd-dispatcher/configured.d. expected mode=0o755, uid=0, gid=0; got mode=0o750, uid=0, gid=0` in the journal and that `/tmp/test` does not exist, i.e. the hook was never run.

### Expected behavior
networkd-dispatcher works.

### Notify maintainers

@onny

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.95, NixOS, 23.05 (Stoat), 23.05.20230228.6c42603`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/dcrhsvahgmbadn99zmbz0p9dd4w1mmni-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218930
