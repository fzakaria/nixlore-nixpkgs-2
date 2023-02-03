From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: handbrake: cant build its ffmpeg
Date: Fri, 03 Feb 2023 08:50:54 +0000
Message-ID: <211297.c1415381186@nixpkgs.nixlore.dev>
In-Reply-To: <211297@nixpkgs.nixlore.dev>
References: <211297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211297#issuecomment-1415381186
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
_: prev: let
  inherit (prev) lib;
in {
  handbrake = prev.handbrake.overrideAttrs (old: let
    version = "1.6.1";

    src = prev.fetchFromGitHub {
      owner = "HandBrake";
      repo = "HandBrake";
      rev = version;
      sha256 = "sha256-0MJ1inMNA6s8l2S0wnpM2c7FxOoOHxs9u4E/rgKfjJo=";
    };

    ffmpegVersion = "5.1.1";
    ffmpegPatchesDir = "${src}/contrib/ffmpeg";
    ffmpegCustom = prev.ffmpeg_5-full.overrideAttrs (old: {
      version = ffmpegVersion;
      src = prev.fetchurl {
        url = "https://www.ffmpeg.org/releases/ffmpeg-${ffmpegVersion}.tar.bz2";
        hash = "sha256-zQ4W+QNCEmbVzN3t97g7nldUrvS596fwbOnkyALwVFs=";
      };
      patches = lib.pipe ffmpegPatchesDir [
        builtins.readDir
        (lib.filterAttrs (
          name: type:
            type == "regular" && builtins.match ".+\\.patch" name != null
        ))
        (lib.mapAttrsToList (name: _: "${ffmpegPatchesDir}/${name}"))
        (patches: old.patches or [] ++ patches)
      ];
    });

    ffmpegOldName = "ffmpeg-full-4.4.1";
    ffmpegOld = lib.findSingle (p: p.name == ffmpegOldName) null null old.buildInputs;

    buildInputs = (lib.remove ffmpegOld old.buildInputs) ++ [ffmpegCustom prev.svt-av1];
  in {
    inherit version src buildInputs;
  });
}
```
