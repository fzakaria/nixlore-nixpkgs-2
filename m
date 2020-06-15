From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway: xwayland: Fractional scaling is broken after suspend
Date: Mon, 15 Jun 2020 21:59:45 +0000
Message-ID: <90535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90535
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Fractional scaling is broken after suspend.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable fractional scaling in sway config
```
output eDP-1 {
  scale 1.5
  scale_filter linear
}
```
2. Open an Xwayland application like Atom
2. Close lid / suspend
3. Xwayland application scaling is broken

**Expected behavior**
Scaling should be correct after suspend.

**Screenshots**
![20200615_22h55m37s_grim](https://user-images.githubusercontent.com/1482768/84709848-3ee46500-af63-11ea-95f0-a05f262670dc.png)
![20200615_23h20m13s_grim](https://user-images.githubusercontent.com/1482768/84709857-43a91900-af63-11ea-9de9-967a8b60d20f.png)

**Notify maintainers**
@gnidorah @primeos @colemickens 

**Metadata**
```
 ✘ asbachb@nixos  ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.46, NixOS, 20.03.2157.db31e48c5c8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(asbachb): `""`
 - channels(root): `"nixos-20.03.2157.db31e48c5c8, nixos-unstable-20.09pre228204.467ce5a9f45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sway xwayland
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90535
