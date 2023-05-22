From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: init at 0.12.0
Date: Mon, 22 May 2023 02:30:13 +0000
Message-ID: <214428.c1556426489@nixpkgs.nixlore.dev>
In-Reply-To: <214428@nixpkgs.nixlore.dev>
References: <214428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214428#issuecomment-1556426489
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick overview of what I'm seeing so far. I'm fine with merging this as is, but it will likely require more patching down the road. For now, I would like to collect more experience with it, and get others to chime in.

---

What works:
- RTSP Streaming
- Storage View
- System View
  -  Hardware Acceleration Statistics
     - needs `LIBVA_DRIVER_NAME=radeonsi` for vaapi with AMD GPUs :shrug: 

What does not work:
- Logs
  - expects file based logs, we use systemd-journald, process is not allowed to query the journal
- Recordings
  - Unclear, getting corrupt recording segments with the streams I use
    ```
    frigate.record                 WARNING : Failed to probe corrupt segment /var/cache/frigate/stmarkus-20230522043027.mp4: 1 - b'[mov,mp4,m4a,3gp,3g2,mj2 @ 0x1afaf80] moov atom not found\n/var/cache/frigate/stmarkus-20230522043027.mp4: Invalid data found when processing input\n'
    frigate.record                 WARNING : Discarding a corrupt recording segment: /var/cache/frigate/stmarkus-20230522043027.mp4
    ```
- Restart from within the app
- Automatic go2rtc integration, uses bespoke [script](https://github.com/blakeblackshear/frigate/blob/v0.12.0/docker/rootfs/usr/local/go2rtc/create_config.py) for config generation

Untested:
- Clips
- Events
  - don't have the camera input for that currently
- Birdeye View
  - saw it stream data over a websockets, but nothing happened; possibly related to events
