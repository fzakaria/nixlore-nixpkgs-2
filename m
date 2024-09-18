From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Wed, 18 Sep 2024 22:10:58 +0000
Message-ID: <180872.c2359492854@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2359492854
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Did I get it right? Or something else clobbered my config? If it's indeed the commit [89eb93d](https://github.com/NixOS/nixpkgs/commit/89eb93dc3ffda68535d6ee51a7825f1de31ae658)
> 
> I changed the module to link the generated configuration to /etc/wpa_supplicant.conf, because otherwise the file is not easily accessible (you'd need to look at the daemon argv, or inspect the systemd unit). That said, I have no idea what `nixos-rebuild switch` does if a file exists in place of a link it has to create. I just didn't think of this, sorry...
> 
> > /etc/wpa_supplicant.conf contained a single static network set up: network={ssid=...,psk=...}
> 
> Did that ever work at all? Were you manually starting the wpa_supplicant daemon? AFAIK, without `cfg.allowAuxiliaryImperativeNetworks` NixOS does not look at `/etc/wpa_supplicant.conf` at all.

No manual `wpa_supplicant` start. The setup worked fine for a few years.

I have another system that did not update yet. It looks like something is copying `/etc/wpa_supplicant.conf` to `/run/wpa_supplicant/wpa_supplicant.conf`:

```
$ systemctl status wpa_supplicant-wlp0s20f3.service
● wpa_supplicant-wlp0s20f3.service - WPA Supplicant instance for interface wlp0s20f3
     Loaded: loaded (/etc/systemd/system/wpa_supplicant-wlp0s20f3.service; enabled; preset: enabled)
     Active: active (running) since Wed 2024-08-07 23:47:17 BST; 1 month 11 days ago
   Main PID: 830 (wpa_supplicant)
        CPU: 8.382s
     CGroup: /system.slice/wpa_supplicant-wlp0s20f3.service
             └─830 wpa_supplicant -iwlp0s20f3 -s -u -Dnl80211,wext -c /run/wpa_supplicant/wpa_supplicant.conf
...
```

All network-relevant `configuration.nix` bits from this not yet updated machine:

```nix
  networking.wireless.enable = true;
  networking.wireless.interfaces = ["wlp0s20f3"];
  networking.useDHCP = false;
  networking.interfaces.wlp0s20f3.useDHCP = true;
```

`/etc/wpa_supplicant.conf` is a manually written local file with two networks defined.
