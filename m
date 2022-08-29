From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oauth2_proxy systemd service needs dependency on network-online.target
Date: Mon, 29 Aug 2022 05:35:03 +0000
Message-ID: <188764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188764
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When booting my server, `oauth2_proxy.service` fails with the following error message:
```
ERROR: Failed to initialise OAuth2 Proxy: error intiailising provider: could not create provider data: error building OIDC ProviderVerifier: could not get verifier builder: error while discovery OIDC configuration: failed to discover OIDC configuration: error performing request: Get "https://<removed_for_privacy>.../.well-known/openid-configuration": dial tcp 10.0.9.12:443: connect: network is unreachable
```
When starting the service on a running system, the failure does not occur.

The problems seems to be that the systemd service does not require `network-online.target`. At least adding the following lines to the nixos configuration fixes the problem:
```
systemd.services."oauth2_proxy" = {
  wants = [ "network-online.target" ];
  after = [ "network-online.target" ];
};
```
Note that the original systemd service created by the module has `after = [ "network.target" ]`. But this seems to be the wrong target, according to https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget:

> `network.target` has very little meaning during start-up. [...]

### Notify maintainers

@yorickvP @knl @joachifm @zowoq @rimmington @ncfavier @mkaito @kamilchm @jml @dasJ @infinisil @JohnAZoidberg

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.15.63, NixOS, 22.05 (Quokka)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.1`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188764
