From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.5.1 -> 1.6.1
Date: Fri, 27 Jan 2023 05:37:38 +0000
Message-ID: <212306.c1406044262@nixpkgs.nixlore.dev>
In-Reply-To: <212306@nixpkgs.nixlore.dev>
References: <212306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212306#issuecomment-1406044262
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this runs fine for me on x86_64-linux (wayland/sway), but the new svt-avt package input added in this patch breaks the aarch64-linux build in a new way:

```console
$ nix build '.#legacyPackages.aarch64-linux.handbrake'
error: Package ‘svt-av1-1.4.1’ in /nix/store/1w97dryirwh60407sg97x521m0aisln4-source/pkgs/tools/video/svt-av1/default.nix:31 is marked as broken, refusing to evaluate.
```

ffmpeg-full special-cases a few dependencies, presumably to work around platform-specific issues like this:
```nix
ffmpeg-full = callPackage ../development/libraries/ffmpeg-full {
    svt-av1 = if stdenv.isAarch64 then null else svt-av1;
    rtmpdump = null; # Prefer the built-in RTMP implementation
    # The following need to be fixed on Darwin
    libjack2 = if stdenv.isDarwin then null else libjack2;
    libmodplug = if stdenv.isDarwin then null else libmodplug;
    libmfx = if stdenv.isDarwin then null else intel-media-sdk;
    libpulseaudio = if stdenv.isDarwin then null else libpulseaudio;
    samba = if stdenv.isDarwin then null else samba;
    inherit (darwin.apple_sdk.frameworks)
      Cocoa CoreServices CoreAudio AVFoundation MediaToolbox
      VideoDecodeAcceleration VideoToolbox;
  };
  ```
  
  i guess if you want to ditch it maybe you have to replicate some of that?
