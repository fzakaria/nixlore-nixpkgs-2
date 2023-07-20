From: "joshpearce" <joshpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulogd.conf ini file should allow duplicate keys
Date: Thu, 20 Jul 2023 09:17:04 +0000
Message-ID: <244469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244469
X-GitHub-Login: joshpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As seen in the example config file (1), ulogd.conf can contain multiple keys with the same name (plugin, stack), but the settings formatter fails in nixos if there are multiple keys with the same name.

(1) https://git.netfilter.org/ulogd2/tree/ulogd.conf.in

### Steps To Reproduce
Steps to reproduce the behavior:
1. configure ulogd with two or more plugins or stacks
2. nixos-rebuild

### Expected behavior
The build succeeds and the generated ini file has the desired entries

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Need to change formatter definition to: `settingsFormat = pkgs.formats.ini { listsAsDuplicateKeys = true; };`

### Notify maintainers
@p-h 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230605.70f7275`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(josh): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244469
