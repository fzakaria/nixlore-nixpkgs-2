From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager fails to connect to enterprise network
Date: Fri, 30 Sep 2022 05:58:26 +0000
Message-ID: <193646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193646
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is more information on the [Red Hat issue](https://bugzilla.redhat.com/show_bug.cgi?id=2077973) but the wpa_supplicant used by NetworkManager fails due to OpenSSL "unsafe legacy renegotiation disabled" error. This happens on networks from [aruba](https://en.wikipedia.org/wiki/Aruba_Networks) on the unstable channel.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Connect to an enterprise network affected by this bug. (e.g. Aruba)
2. connection keeps prompting for passwords
3. fails to connect

### Expected behavior

successfully connect to the enterprise network

### Additional context

This might be an upstream issue, but there should at least be a configuration option that should change the openssl config used by wpa_supplicant used by networkmanager so that it is possible to connect to these networks.

### Notify maintainers

@domenkozar @obadz @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.05 (Quokka), 22.05.3300.82379884b2e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
This is the metadata on the version that works (22.05)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193646
