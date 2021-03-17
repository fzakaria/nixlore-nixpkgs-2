From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken Nixops builds when documentation is enabled
Date: Wed, 17 Mar 2021 20:30:05 +0000
Message-ID: <116668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116668
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Configurations break when documentation is enabled.

Error:
```
building all machine configurations...
error: --- ThrownError --------------------------------------------------------------------------------------------------------------------------------------------- nix-build
Nextcloud v18 has been removed from `nixpkgs` as the support for it was dropped
by upstream in 2021-01. Please upgrade to at least Nextcloud v19 by
declaring

    services.nextcloud.package = pkgs.nextcloud19;

in your NixOS config.

[1] https://docs.nextcloud.com/server/18/admin_manual/release_schedule.html
```[Complete trace here](https://gist.github.com/cab404/75e7400487bb50a774f493de846eaf53)

**To Reproduce**
Steps to reproduce the behavior:
1. Checkout https://github.com/cab404/nixpkgs-nextcloud-bug
2. `nix-shell -p nixFlakes`
3. `nix develop / direnv` to get correct environment
4. `nixops create -n testconfig ./machines.nix; nixops deploy -d "output uuid of nixops create"`

**Notify maintainers**

@Ma27

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.2, NixOS, 21.05.20210306.102eb68 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre269343.758b29b5a28"`
 - channels(cab): `"home-manager, nixos-stable-20.09.3087.2394284537b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116668
