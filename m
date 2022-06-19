From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin cannot stream data since 22.05
Date: Sun, 19 Jun 2022 21:37:45 +0000
Message-ID: <178123.c1159814884@nixpkgs.nixlore.dev>
In-Reply-To: <178123@nixpkgs.nixlore.dev>
References: <178123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178123#issuecomment-1159814884
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think i've found the culprit. after upgrading jellyfin, the software continues using the `old` ffmpeg software ( linked to glibc2.33 ) and ignores the configuration done via the systemd service file. This is due to the encodning configuration at `/var/lib/jellyfin/config/encoding.xml`. It smells like an upstream-issue where the `--ffmpeg` flag does not re-configure the `encoding.xml` file.

This might be the same issue as https://github.com/jellyfin/jellyfin/issues/4449 . It has been fixed in 10.8.0 (saving the settings in the web UI no longer auto-overwrites this setting), but perhaps on existing installations, due to the path already having been saved to the settings file, the `--ffmpeg` is ignored.

## For Jellyfin 10.8.0 (currently only in the unstable channel)

It seems to me that clearing the ffmpeg path field in the UI, and saving the settings will fallback to `--ffmpeg`  value correctly. Clearing the field results in this XML:
```xml
<EncoderAppPath />
<EncoderAppPathDisplay>/nix/store/4cspn4sjk8sqidjmq9csbwincfsnq2q4-jellyfin-ffmpeg-5.0.1-5/bin/ffmpeg</EncoderAppPathDisplay>
```
Subsequent "saves" do not set `EncoderAppPath`, that is, do not override the default given by `--ffmpeg`, as long as the field is not actually edited.

## For Jellyfin 10.7.x (22.05 and below)

Yeah, this issue sucks. Until you upgrade to JF 10.8.0 (NixOS unstable or 22.11), inserting the path to the new ffmpeg will fix this (whether by editing the XML, or the UI setting). After the upgrade, you should do as recommended in the previous section.
