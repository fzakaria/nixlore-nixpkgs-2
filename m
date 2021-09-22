From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [wpa_supplicant] Missing dbus dependency in service file...?
Date: Wed, 22 Sep 2021 10:51:42 +0000
Message-ID: <138900.c924816587@nixpkgs.nixlore.dev>
In-Reply-To: <138900@nixpkgs.nixlore.dev>
References: <138900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138900#issuecomment-924816587
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I assumed you were talking about `nixos-unstable` because the `networking.wireless` modules has been heavily reworked recently. In 21.05 wpa_supplicant always enable the dbus control interface, but I'm not sure that's what you're talking about, now...

> Then I added a config (systemd.services."wpa_supplicant".serviceConfig = { "Type" = "dbus"; };).

This changes how the wpa_supplicant service works in NixOS. It may solve your particular issue but is not needed in general.

I need more details to figure out why it's failing. What does the journal (`journalctl -u wpa_supplicant`) say?
