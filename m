From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Wed, 18 Sep 2024 20:57:14 +0000
Message-ID: <180872.c2359391272@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2359391272
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did I get it right? Or something else clobbered my config? If it's indeed the commit https://github.com/NixOS/nixpkgs/commit/89eb93dc3ffda68535d6ee51a7825f1de31ae658

I changed the module to link the generated configuration to /etc/wpa_supplicant.conf, because otherwise the file is not easily accessible (you'd need to look at the daemon argv, or inspect the systemd unit). That said, I have no idea what `nixos-rebuild switch` does if a file exists in place of a link it has to create. I just didn't think of this, sorry...

> /etc/wpa_supplicant.conf contained a single static network set up: network={ssid=...,psk=...}

Did that ever work at all? Were you manually starting the wpa_supplicant daemon? AFAIK, without `cfg.allowAuxiliaryImperativeNetworks` NixOS does not look at `/etc/wpa_supplicant.conf` at all.

>  is there a chance to get a failsafe assert to be added so that users would not lose their network setup after an upgrade?

I don't think so... at evaluation time I can't inspect the filesystem to assert the link would overwrite an existing file.
I guess I could create the link from the wpa_supplicant service, instead of using `environment.etc`, but this is more of an issue with the activation script. (if that's really what happened in your case)
