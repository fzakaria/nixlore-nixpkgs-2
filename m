From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: With nix options changes, first substituter is always cache.nixos.org
Date: Sun, 06 Feb 2022 13:53:58 +0000
Message-ID: <158356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158356
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It seems with the move from `nix.binaryCaches` to `nix.settings.substituters`, the first substitutes server is always `https://cache.nixos.org` which defeats the use of a local caching server. 

`/etc/nix/nix.conf` with `nix.settings.substituters = [ "http://10.42.42.150/" "https://cache.nixos.org" ];`
```
substituters = https://cache.nixos.org/ http://10.42.42.150/ https://cache.nixos.org
```

If I use mkForce to force a value with `nix.settings.substituters = pkgs.lib.mkForce [ "http://10.42.42.150/" "https://cache.nixos.org" ];` I get the following `/etc/nix/nix.conf`
```
substituters = http://10.42.42.150/ https://cache.nixos.org
```

### Steps To Reproduce

Define a custom substituter `nix.settings.substituters = [ "http://10.42.42.150/" ];` , check `grep ^substituters /etc/nix/nix.conf`, you will have `https://cache.nixos.org` first in the list.


### Expected behavior

It seems `https://cache.nixos.org` is always merged first in the list, it should be merged after the user defined value.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158356
