From: "il2020" <il2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Connect uses ipv6 only
Date: Wed, 14 Jul 2021 13:16:15 +0000
Message-ID: <130176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130176
X-GitHub-Login: il2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
KDE Connect uses ipv6 only and I can't pairing devices, because my network working ipv4 only.

**To Reproduce**
1. Add to /etc/nixos/configuration.nix:
```yml
environment.systemPackages = with pkgs; [
    kdeconnect
];
```
2. `sudo nixos-rebuild switch`
3. Run KDE Connect from Plasma and pair an Android device with KDE Connect app.

**Expected behavior**
Device found and I can to connect it.

**Additional context**
```
$ lsof -i -n | grep kde
.kdeconne 30908   il   10u  IPv6 272970      0t0  UDP *:xmsg 
.kdeconne 30908   il   12u  IPv6 272971      0t0  TCP *:xmsg (LISTEN)
```
```
$ plasmashell -v
plasmashell 5.21.5
```

**Notify maintainers**
@FRidh

**Metadata**
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev
copying path '/nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1471.a7512bb64b1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(il): `""`
 - channels(root): `"nixos-21.05.1471.a7512bb64b1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
???

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130176
