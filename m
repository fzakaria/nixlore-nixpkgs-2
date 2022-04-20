From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulseaudio: enable advanced bluetooth codecs
Date: Wed, 20 Apr 2022 20:49:59 +0000
Message-ID: <168012.c1104443787@nixpkgs.nixlore.dev>
In-Reply-To: <168012@nixpkgs.nixlore.dev>
References: <168012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168012#issuecomment-1104443787
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Common pitfalls when testing this:

1. make sure to restart pulseaudio after system rebuild with either `pulseaudio -k` or `systemctl --user restart pulseaudio`
2. check whether the codec endpoints are registered to the bluetooth daemon:
    - `journalctl -b -u bluetooth.service | grep ldac`
    - `journalctl -b -u bluetooth.service | grep aptx`
3. codec switching can be done via `pavucontrol`, make sure it is built from this branch as well
    - the codecs supported by your device can also be queried via `pactl`, see the [PulseAudio release notes](https://www.freedesktop.org/wiki/Software/PulseAudio/Notes/15.0/#supportforldacandaptxbluetoothcodecsplussbcxqsbcwithhigher-qualityparameters) for further instructions
