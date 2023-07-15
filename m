From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.networkmanager.dns = systemd-resolved fails because of dbus
Date: Sat, 15 Jul 2023 00:54:46 +0000
Message-ID: <243565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243565
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I tried to change the default networkmanager DNS resolver with "systemd-resolved" (to test it mostly)
```
       networking.networkmanager.dns
           Set the DNS (‘resolv.conf’) processing mode.

           A description of these modes can be found in the main section of https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html[1] or in NetworkManager.conf(5).

           Type: one of “default”, “dnsmasq”, “unbound”, “systemd-resolved”, “none”
```

but after a nixos-rebuild, I would get 
```
resolvectl query google.be
google.be: resolve call failed: Unit dbus-org.freedesktop.resolve1.service not found.
org.freedesktop.resolve1.service': Unit dbus-org.freedesktop.resolve1.service not found.
```

### Steps To Reproduce
with networkmanager enabled, rebuild nixos with  `networking.networkmanager.dns = "systemd-resolved";` and run `resolvectl query google.be`

### Expected behavior
Either fix the issue but I feel like with dbus it's not straightforward, otherwise add some more doc in `man configuration.nix`

It's on unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243565
