From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Wed, 29 May 2024 12:50:57 +0000
Message-ID: <130882.c2137339830@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-2137339830
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even with `sound.enable = true;`?

`sound.enable = true` [isn't recommended anymore with a PipeWire setup](https://nixos.wiki/wiki/PipeWire).

Enabling it anyways, the only effect seems to be to add an `alsa-store` systemd service:

```
● alsa-store.service - Store Sound Card State
     Loaded: loaded (/etc/systemd/system/alsa-store.service; enabled; preset: enabled)
     Active: active (exited) since Wed 2024-05-29 13:47:38 WEST; 10s ago
    Process: 52557 ExecStart=/nix/store/204ak4443zipfr2yi6y5wal05bck1qqg-coreutils-9.3/bin/mkdir -p /var/lib/alsa (code=exited, status=0/SUCCESS)
```

...that creates the `/var/lib/alsa` directory, which leads to the ALSA settings be persisted once changed, so slight improvement in the sense that I no longer have to change the ALSA state on reboot.

Not sure if that interferes with Pipewire though.
