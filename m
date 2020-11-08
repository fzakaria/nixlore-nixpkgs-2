From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme service fails at step NAMESPACE spawning
Date: Sun, 08 Nov 2020 10:17:20 +0000
Message-ID: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When trying to run my acme service, I get this systemd error. My nixpkgs in currently following the `unstable` channel, on this commit: `34ad166a830d3ac1541dcce571c52231f2f0865a`

```
security.acme.acceptTerms = true;
security.acme.certs."alarei.kookie.space" = {
  email = "letsencrypt@spacekookie.de";
  webroot = "/var/lib/acme/acme-challenge";
  extraDomainNames = [ 
    # .... more here
  ];
  group = "nginx";
};
```

A cat of the unit that gets generated

```
[Unit]
After=network.target network-online.target acme-fixperms.service nss-lookup.target acme-selfsigned-alarei.kookie.space.service
Description=Renew ACME certificate for alarei.kookie.space
Wants=network-online.target acme-fixperms.service acme-selfsigned-alarei.kookie.space.service

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/kn1c5cbjnv7rmz6myrkf4iiifwsqgwsk-glibc-locales-2.32/lib/locale/locale-archive"
Environment="PATH=/nix/store/6mxv8qg3p1i40zyh2wg7hxyxc9wmmf8n-lego-4.0.1/bin:/nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin:/nix/store/1avv8qnga55v6kyh9bvv72pf1nwhivv7-diffutils-3.7/bin:/nix/store/7fdm1ij6f7xwjmhpici1bh3xh08n0sp7-coreutils-8.31/bin:/nix/store/ny7vshs45d5k193ql3b51dak0hjwwqc2-findutils-4.7.0/bin:/nix/store/4crjhnvd8yhk063r7pwxpw6k>
Environment="TZDIR=/nix/store/bmrzi43cbz912y3g9q3iapyy7h5iz6qr-tzdata-2019c/share/zoneinfo"



BindPaths=/var/lib/acme/.lego/accounts/a08753dac6798f4adeab:/tmp/accounts /var/lib/acme/alarei.kookie.space:/tmp/out /var/lib/acme/.lego/alarei.kookie.space/549839e4ae8616de7ad5:/tmp/certificates 
ExecStart=/nix/store/v4yr3llvhm4cjlsmyyplhz5drm4q5s91-unit-script-acme-alarei.kookie.space-start/bin/acme-alarei.kookie.space-start 
ExecStartPost=+/nix/store/89zaac695xcpq76njkns5hp9sg616fmd-acme-postrun
Group=nginx
PrivateTmp=true
ProtectSystem=full
StateDirectory=acme/alarei.kookie.space acme/.lego/alarei.kookie.space acme/.lego/alarei.kookie.space/549839e4ae8616de7ad5
StateDirectoryMode=750
Type=oneshot
UMask=27
User=acme
WorkingDirectory=/tmp
```

The full log for the unit:

```
Nov 08 11:10:35 gaia systemd[1]: Starting Renew ACME certificate for alarei.kookie.space...
Nov 08 11:10:35 gaia systemd[3648]: acme-alarei.kookie.space.service: Failed to set up mount namespacing: /run/systemd/unit-root/tmp/accounts: No such file or directory
Nov 08 11:10:35 gaia systemd[3648]: acme-alarei.kookie.space.service: Failed at step NAMESPACE spawning /nix/store/v4yr3llvhm4cjlsmyyplhz5drm4q5s91-unit-script-acme-alarei.kookie.space-start/bin/acme-alarei.kookie.space-start: No such file or directory
Nov 08 11:10:35 gaia systemd[1]: acme-alarei.kookie.space.service: Main process exited, code=exited, status=226/NAMESPACE
```

**Additional context**

I don't know if this is an acme module issue, or if it's a general systemd issue that only manifests itself in this module. I'm also not sure  if the `accounts` file it fails on has actually ever existed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103121
