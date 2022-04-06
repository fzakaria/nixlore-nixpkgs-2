From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor never finishes bootstrapping in the systemd service
Date: Wed, 06 Apr 2022 03:20:06 +0000
Message-ID: <167463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167463
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
At launch, the Tor daemon never finishes bootstrapping, it is stuck at 0%.
However when launching manually in a terminal, tor does starts, since it's using a default configuration instead.
### Steps To Reproduce
Steps to reproduce the behavior:
1. `tor.enable = true; tor.client.enable = true;`
2. check logs `journalctl -ef -u tor`

### Expected behavior
Tor should start.

### Additional context
```console
Starting Tor Daemon...
Apr 06 05:05:33.657 [notice] Tor 0.4.6.10 running on Linux with Libevent 2.1.12-stable, OpenSSL 1.1.1n, Zlib 1.2.11, Liblzma 5.2.5, Libzstd 1.5.2 and Glibc 2.33 as libc.
Apr 06 05:05:33.657 [notice] Tor can't help you if you use it wrong! Learn how to be safe at https://support.torproject.org/faq/staying-anonymous/
Apr 06 05:05:33.657 [notice] Read configuration file "/nix/store/p7ssp6fp8l8p82n94jkmbcqmdvw8mgls-torrc".
Configuration was valid
Started Tor Daemon.
Apr 06 05:05:33.731 [notice] Tor 0.4.6.10 running on Linux with Libevent 2.1.12-stable, OpenSSL 1.1.1n, Zlib 1.2.11, Liblzma 5.2.5, Libzstd 1.5.2 and Glibc 2.33 as libc.
Apr 06 05:05:33.731 [notice] Tor can't help you if you use it wrong! Learn how to be safe at https://support.torproject.org/faq/staying-anonymous/
Apr 06 05:05:33.731 [notice] Read configuration file "/nix/store/p7ssp6fp8l8p82n94jkmbcqmdvw8mgls-torrc".
Apr 06 05:05:33.733 [notice] Opening Socks listener on 127.0.0.1:9050
Apr 06 05:05:33.733 [notice] Opened Socks listener connection (ready) on 127.0.0.1:9050
Apr 06 05:05:33.000 [notice] Parsing GEOIP IPv4 file /nix/store/v4jglpa7c2kmsng9000779kqc0sa16rd-tor-0.4.6.10-geoip/share/tor/geoip.
Apr 06 05:05:33.000 [notice] Parsing GEOIP IPv6 file /nix/store/v4jglpa7c2kmsng9000779kqc0sa16rd-tor-0.4.6.10-geoip/share/tor/geoip6.
Apr 06 05:05:33.000 [notice] Bootstrapped 0% (starting): Starting
Apr 06 05:05:34.000 [notice] Starting with guard context "default"
```

### Notify maintainers
@thoughtpolice @joachifm @prusnak

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.27-xanmod1-tt, NixOS, 22.05 (Quokka), 22.05.20220403.bc4b9ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - nixpkgs: `/nix/store/dpj59pj2msmd25q4mdmbvpmaa2j814rm-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167463
