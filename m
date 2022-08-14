From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Sun, 14 Aug 2022 23:28:09 +0000
Message-ID: <186548.c1214472676@nixpkgs.nixlore.dev>
In-Reply-To: <186548@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#issuecomment-1214472676
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before merging, it's important for me to state to some people, why this PR might break their working OBS setup:

1. In the whole nixpkgs' ecosystem, if you install a package, you don't get their dependencies' stuff in your final environment, see how installing MPV does not add FFmpeg:
```console
╭─pedrohlc at desktop in /home/pedrohlc
╰─λ mpv --version
mpv 0.34.1 Copyright © 2000-2021 mpv/MPlayer/mplayer2 projects
 built on UNKNOWN
FFmpeg library versions:
   libavutil       56.70.100
   libavcodec      58.134.100
   libavformat     58.76.100
   libswscale      5.9.100
   libavfilter     7.110.100
   libswresample   3.9.100
FFmpeg version: 4.4.2

╭─pedrohlc at desktop in /home/pedrohlc
╰─λ ffmpeg --help
fish: Unknown command: ffmpeg
```

2. The current state of `wrapOBS` (before this PR), was creating a single derivation with the `/bin`, `/lib` and `/share` of OBS and its plugins, all smashed, and adding this to the system's environment.

3. As a side effect of (2), one could access the binaries of plugins in the final derivation, this is not intended as seen in (1), this is merely a polluted environment:
```console
╭─pedrohlc at desktop in /home/pedrohlc
╰─λ obs-glcapture true
╭─pedrohlc at desktop in /home/pedrohlc
╰─λ obs --version
OBS Studio - 27.2.4 (linux)
```

4. (2) was not really required since OBS accepts settings plugins through envvars. But we do need the binary and the desktop unit in the final derivation. So we just dropped the pollution in this PR.

5. To fix your setup, just add the plugin that has the binaries you want to `environment.systemPackages` or `home.packages`. Files won't duplicate since the same derivation will be used.
