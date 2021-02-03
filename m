From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Wed, 03 Feb 2021 03:01:08 +0000
Message-ID: <110615.c772181737@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-772181737
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: changing any configuration atm basically means replacing the relevant config file either by writing its contents to `services.pipewire.config` or by adding an entry to `services.pipewire.sessionManagerEtcFiles` i.e.:
```
services.pipewire.sessionManagerEtcFiles = {
  "pipewire/media-session.d/alsa-monitor.conf" = { text = "#generate file contents somehow here"; };
};
```

It's super ugly but I'm not familiar enough with the nixos module system to come up with anything better right now and don't really have time nor motivation to figure out something fancy. The whole affair is made more complicated by the fact that I don't know how the configuration for other session managers would look. Likely the most elegant solution would be to delegate session manager configuration to session manager-specific modules. This would mean splitting pipewire-session-manager into its own package and adding a separate module for it.
