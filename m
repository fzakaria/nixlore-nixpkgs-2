From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Wed, 03 Feb 2021 22:00:16 +0000
Message-ID: <110615.c772852977@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-772852977
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay this looks a lot nicer. Whoever wants to try, here is what I'm using currently:
```
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;

    # use the example session manager
    pwms.enable = true;
  };
```

For customizing the configuration there are attrsets that get converted to pipewire and pipewire-media-session config files:
`services.pipewire.config`
`services.pipewire.pwms.config`
`services.pipewire.pwms.alsaMonitorConfig`
`services.pipewire.pwms.bluezMonitorConfig`
`services.pipewire.pwms.v4l2MonitorConfig`
