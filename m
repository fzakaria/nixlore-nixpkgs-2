From: "lions-tech" <lions-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dendrite: private_key must be set and private_key can not be automatically generated
Date: Wed, 12 Apr 2023 06:14:28 +0000
Message-ID: <225845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225845
X-GitHub-Login: lions-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting up the dendrite matrix server, one must specify a `settings.global.private_key` otherwise it will not build (`error: The option 'services.dendrite.settings.global.private_key' is used but not defined`). That is because the `private_key` option does not have a default. Additionally the `private_key` must be generated manually after boot, if the service module is not overriden. IMO that is very impractical.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup a minimal flake with a minimal dendrite config as follows:
```nix
services.dendrite = {
  enable = true;
  settings.global.server_name = "localhost";
};
```
2. Try to build the flake

### Expected behavior
Should build without needing to specify a `private_key` explicitely and should generate a `private_key` on startup.

### Additional context
Here is how I implemented the private_key generation locally:
```nix
systemd.services.dendrite.serviceConfig.ExecStartPre = lib.mkForce [
  ''${pkgs.bash}/bin/bash -c "if [ ! -f ${private_key} ]; then ${pkgs.coreutils}/bin/mkdir -p /etc/dendrite/keys; ${pkgs.dendrite}/bin/generate-keys --private-key ${private_key}; ${pkgs.coreutils}/bin/chmod 666 ${private_key}; fi;"''
  ''${pkgs.envsubst}/bin/envsubst -i ${configurationYaml} -o ${configPath}''
];
```
Note: `private_key` is defined in a `let` block.

Last tested with https://github.com/NixOS/nixpkgs/blob/2c19718beed29f1b627a3a143653487318d6511c/nixos/modules/services/matrix/dendrite.nix

**Edit:** Above proposal requires `systemd.services.dendrite.serviceConfig.DynamicUser` to be `false`. Otherwise the service can not write to `/etc/dendrite/`.


### Notify maintainers
@ma27 @fadenb @mguentner @ekleog @ralith @dandellion @sumnerevans

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

This the ouptut on the machine on which I want to build:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.103, NixOS, 22.11 (Raccoon), 22.11pre431886.eac7da7b519-esg`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"vas"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/vas/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225845
