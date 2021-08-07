From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager-wait-online is not waiting for a connection to be ready
Date: Sat, 07 Aug 2021 23:43:19 +0000
Message-ID: <133063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133063
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`NetworkManager-wait-online.service` is executing `nm-online -s -q` 

From the description `-s, --wait-for-startup      Wait for NetworkManager startup instead of a connection`

So `network-online.target` always report `Reached target Network is Online.` even no network cable is plugged in.

### Expected behavior

`network-online.target` is reached after a network-manager connection is setup

### Additional context

`networkmanager.nix` may need to add an option to remove the `-s` parameter from `nm-online` provided by `NetworkManager-wait-online.service` or remove it by default.
### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2132.733682c3292 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133063
