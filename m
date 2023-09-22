From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitcoind NixOS module: "enable" option can't be used to disable the service
Date: Fri, 22 Sep 2023 15:23:46 +0000
Message-ID: <256714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256714
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The bitcoind NixOS module has the option `services.bitcoind.<name>.enable` which is defined as follows:

`enable = mkEnableOption (lib.mdDoc "Bitcoin daemon");`

However, the module doesn't make use of this option. The code which traverses the `services.bitcoind.<name>` to build the bitcoind configuration for each instance, doesn't make use of the `enable` option to filter out configurations for which `enable` is set to false.

Sometimes, it may be necessary to disable bitcoind, at least for a while. Currently, the only way to do that is to remove the configuration entirely.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure bitcoind through `services.bitcoind.<name>`.
2. Make sure that `services.bitcoind.<name>.enable` is set to `false`.
3. Build the NixOS configuration.
4. Run `ls ./result/etc/systemd/system` and notice that `bitcoind-<name>.service` exists.

### Expected behavior

After setting `services.bitcoind.<name>.enable` to false, when the NixOS configuration is built it should not produce `./result/etc/systemd/system/bitcoind-<name>.service`; Because the service is disabled.

### Notify maintainers

@_1000101

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.3, NixOS, 23.11 (Tapir), 23.11.20230917.d64d76d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/fmx8470ikxc79smss6f7l5hpfkirz1il-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256714
