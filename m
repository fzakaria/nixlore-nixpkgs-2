From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mixxx not detecting JACK as an audio backend when PipeWire with JACK emulation is running
Date: Mon, 31 Jan 2022 15:24:35 +0000
Message-ID: <157529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157529
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running Pipewire with the emulated JACK server, Mixxx does not detect JACK as a suitable audio backend. Other JACK-supporting applications like Carla do so just fine. I'm unsure what could be the cause. Mixxx uses PortAudio to handle all of the communication with jack and it looks like the PortAudio in nixpkgs is up to date but something might be wrong with it? I'm also pinging PortAudio maintainers for visibilit in case, feel free to ignore if this isn't a PortAudio problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.pipewire.enable` and `services.pipewire.jack.enable`
2. Launch Mixxx and open the preferences
3. Try to select JACK as an audio backend in the audio preferences

### Expected behavior
I expect JACK to be available in the audio preferences but only OSS and ALSA show up.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@goibhniu @bfortz @lovek323 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.3, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - channels(tristan): `""`
 - nixpkgs: `/nix/store/rdglycjss277jiy7zinn982jg4q525p9-md3lc3011brc36wdc9fydj2krj9idi8m-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157529
