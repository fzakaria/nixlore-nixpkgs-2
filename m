From: "gianmarcogg03" <gianmarcogg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Peertube should not serve remote avatars as lazy-static
Date: Wed, 26 Jul 2023 17:20:35 +0000
Message-ID: <245567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245567
X-GitHub-Login: gianmarcogg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When having Peertube autoconfigure nginx, the nginx configuration it generates serves remote avatars as `lazy-static` when the [official nginx configuration for Peertube](https://github.com/Chocobozzz/PeerTube/blob/develop/support/nginx/peertube) does not do that, the developer mentioned it in [this other issue](https://github.com/Chocobozzz/PeerTube/issues/5895#issuecomment-1651061613).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the option `configureNginx`.
2. Check remote avatars in the notifications or the subscriptions list.

### Expected behavior
The avatars should load.

### Screenshots
The avatars do not load and empty frames are shown in their place.
![image](https://github.com/NixOS/nixpkgs/assets/28053717/7342b799-727e-4628-9c51-aebc3df1309b)
![image](https://github.com/NixOS/nixpkgs/assets/28053717/75a257d7-08dd-47ea-89ab-0903c9692483)

### Notify maintainers
@immae @Izorkin @mohe2015 @stevenroose 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.12, NixOS, 23.05 (Stoat), 23.05.2209.ac1acba43b2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245567
