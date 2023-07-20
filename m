From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpg123 doesn't play audio with enabled pipewire
Date: Thu, 20 Jul 2023 19:29:53 +0000
Message-ID: <244550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244550
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
mpg123 doesn't play any audio in system with enabled pipewire, attempts to connect JACK server

### Steps To Reproduce
Run `mpg123 /path/to/file.mp3`, it trying output via jack output and hangs.

### Expected behavior
Should output  audio thru alsa pipewire plugin (or pulse plugin and pipewire' pulse emulation)

### Additional context

My  configuration snippet:
```

  hardware.pulseaudio.enable = lib.mkForce false;

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    jack.enable = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };
```
mpg123 output (sample, bit censored)
```
[avn@bulldozer]~/work/labs/(git)-[avnik/infra]-% mpg123 -v /mnt/music/05\ -\ Last\ Dance.mp3 
High Performance MPEG 1.0/2.0/2.5 Audio Player for Layers 1, 2 and 3
	version 1.31.3; written and copyright by Michael Hipp and others
	free software (LGPL) without any warranty but with best wishes
Decoder: x86-64 (AVX)
Trying output module: jack, device: <nil>
Registered as JACK client mpg123.

Directory: /mnt/music

Terminal control enabled, press 'h' for listing of keys and functions.

Playing MPEG stream 1 of 1: 05 - Last Dance.mp3 ...

Warning: You triggered the NtoM drop-sample resampler inside libmpg123.
Warning: You could trade CPU for quality by forcing a supported output rate.
Registered as JACK client mpg123.

MPEG 1.0 L III cbr320 44100 j-s

Title:   Last Dance                                                                      
Comment:                                                                                         Album: 
Year:    2023

> 0000+8112  00:00.00+03:31.86 --- 100=100 320 kb/s 1044 B acc    0 clip p+0.000 
```
PS If I run `mpg123 -o pulse /path/to/file.mp3` everything works

# Metadata

I use 20420ebb2cab12a41f05b9586664cd8dcae95e26 commit of nixpkgs/master at moment of reporting (with few unrelated modifications on top of it)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244550
