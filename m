From: "GHOSCHT" <GHOSCHT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ALVR
Date: Thu, 04 Jan 2024 09:42:23 +0000
Message-ID: <238102.c1876792703@nixpkgs.nixlore.dev>
In-Reply-To: <238102@nixpkgs.nixlore.dev>
References: <238102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238102#issuecomment-1876792703
X-GitHub-Login: GHOSCHT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GHOSCHT Hey did you download the[ audio setup script](https://github.com/alvr-org/ALVR-Distrobox-Linux-Guide/blob/main/audio-setup.sh)? The script is what I'm using to setup the virtual channels that ALVR streams to the headset. Looking at your nix config, it looks pretty much the same as my setup in regards of [pipewire's setup](https://github.com/NovaViper/NixConfig/blob/main/hosts/common/optional/desktop/pipewire.nix). I also have [these lines in my ALVR config](https://github.com/NovaViper/NixConfig/blob/1968b5494e442f05148c53390c516c2551ce0f9b/home/novaviper/dots/alvr/session.json#L1012-L1013), which when I setup ALVR when I switched to the packaged version from the nightly appimage I had, I made ALVR reset my settings and went through the setup wizard.

Thanks for the reminder. I actually did use and look at that script before posting, I realize now I should've included this part.
That's actually what actually made me think ALVR was supposed to spawn an additional pipewire node.
```sh
pactl move-source-output "$(get_playback_source_output_id alsa_capture.vrserver)" "$(get_sink_id_by_name ALVR-AUDIO-Sink)"
```
That command from the audio setup failed at `get_playback_source_output_id alsa_capture.vrserver` and I thought vrserver was a process from ALVR... Well after investigating a bit further I realized it was from SteamVR which means it was all because of SteamVR weirdness. I did a fresh reinstall of my system, fought a bit wih SteamVR error 109 (solved by a new alvr nightly fix) but finally got it to work with one of the newest ALVR Nightly versions. Tbh I can't really say I did anything major to fix it, just reinstall and wait for everything to be resolved.

TLDR: SteamVR was acting up and I thought it was thought by ALVR. Everything works now!
