From: "logan12358" <logan12358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nginx SSL stapling fails when service starts before network is online
Date: Fri, 05 Feb 2021 09:57:54 +0000
Message-ID: <112001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112001
X-GitHub-Login: logan12358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Nginx systemd service may start before the network is online. When using SSL stapling (from `recommendedTlsSettings`), Nginx fails to resolve the certificate's OCSP responder, and gives up on stapling.

**To Reproduce**
1. Configure a NixOS system with `nginx.recommendedTlsSettings = true;`, a manually specified SSL certificate, and ensure that no vhosts have `enableACME = true;`
2. Reboot the system
3. Nginx starts but never sends OCSP responses (see log below)
4. (if you later manually restart Nginx, stapling does work)

**Expected behavior**
Nginx starts and does send OCSP responses.

**Additional context**

Output of `journalctl -b --unit network.target --unit network-online.target --unit nginx --unit dhcpcd`
(note the `nginx: [warn]` lines, and the order between DHCP and Nginx)
```
-- Journal begins at Sun 2021-01-31 17:49:52 UTC, ends at Fri 2021-02-05 08:47:21 UTC. --
Feb 05 05:47:37 myhost systemd[1]: Starting DHCP Client...
Feb 05 05:47:37 myhost dhcpcd[616]: dev: loaded udev
Feb 05 05:47:37 myhost dhcpcd[616]: DUID [redacted]
Feb 05 05:47:37 myhost dhcpcd[616]: ens3: IAID [redacted]
Feb 05 05:47:37 myhost dhcpcd[616]: ens3: adding address [redacted]
Feb 05 05:47:37 myhost systemd[1]: Reached target Network.
Feb 05 05:47:37 myhost systemd[1]: Starting Nginx Web Server...
Feb 05 05:47:37 myhost dhcpcd[616]: ens3: soliciting an IPv6 router
Feb 05 05:47:38 myhost nginx-pre-start[735]: nginx: [warn] "ssl_stapling" ignored, host not found in OCSP responder "r3.o.lencr.org" in the certificate "/run/secrets/myhost.com.crt"
Feb 05 05:47:38 myhost nginx-pre-start[735]: nginx: the configuration file /nix/store/391rcjhbxl4ncw24hpi7fkbjr2wja081-nginx.conf syntax is ok
Feb 05 05:47:38 myhost nginx-pre-start[735]: nginx: configuration file /nix/store/391rcjhbxl4ncw24hpi7fkbjr2wja081-nginx.conf test is successful
Feb 05 05:47:38 myhost systemd[1]: Started Nginx Web Server.
Feb 05 05:47:38 myhost nginx[746]: nginx: [warn] "ssl_stapling" ignored, host not found in OCSP responder "r3.o.lencr.org" in the certificate "/run/secrets/myhost.com.crt"
Feb 05 05:47:38 myhost dhcpcd[616]: ens3: rebinding lease of [redacted]
Feb 05 05:47:38 myhost dhcpcd[616]: ens3: probing address [redacted]/23
Feb 05 05:47:43 myhost dhcpcd[616]: ens3: leased [redacted] for 86400 seconds
Feb 05 05:47:43 myhost dhcpcd[616]: ens3: adding route to [redacted]/23
Feb 05 05:47:43 myhost dhcpcd[616]: ens3: adding default route via [redacted]
Feb 05 05:47:43 myhost dhcpcd[616]: ens3: adding host route to [redacted] via [redacted]
Feb 05 05:47:43 myhost dhcpcd[833]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
Feb 05 05:47:43 myhost dhcpcd[833]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
Feb 05 05:47:43 myhost dhcpcd[833]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
Feb 05 05:47:43 myhost dhcpcd[616]: forked to background, child pid 834
Feb 05 05:47:43 myhost systemd[1]: Started DHCP Client.
Feb 05 05:47:43 myhost systemd[1]: Reached target Network is Online.
Feb 05 05:47:50 myhost dhcpcd[834]: ens3: no IPv6 Routers available
```
When using ACME certificates, the `nginx` service is reloaded when `acme-finished-${certName}.target` is reached, shortly after boot, so this issue is less obvious.

I have worked around this issue by adding these lines, but I don't know if this is the most appropriate solution:
```
systemd.services.nginx.after = [ "network-online.target" ];
systemd.services.nginx.wants = [ "network-online.target" ];
```
**Notify maintainers**
cc (from git blame) @arianvp @m1cr0man

**Metadata**

Output of `nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.92, NixOS, 21.03.20210125.891f607 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- services/web-servers/nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112001
