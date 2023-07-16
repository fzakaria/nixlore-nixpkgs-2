From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi-ffmpeg-codecs broken in newest version
Date: Sun, 16 Jul 2023 10:37:03 +0000
Message-ID: <243618.c1637048768@nixpkgs.nixlore.dev>
In-Reply-To: <243618@nixpkgs.nixlore.dev>
References: <243618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243618#issuecomment-1637048768
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this issue myself yesterday as well. I had reported it to Vivaldi before I realized it was indeed an outdated chromium-ffmpeg dependency. See [this forum post](https://forum.vivaldi.net/topic/88884/page-crash-due-to-read-out-of-range-on-nixos). I wrote a PR at https://github.com/NixOS/nixpkgs/pull/243786 to fix this. For a quick fix, here's the code I have in my overlay to work around this straight away:

```nix
vivaldi-ffmpeg-codecs = previous.vivaldi-ffmpeg-codecs.overrideAttrs (prev: rec {
    version = "111306";
    src = final.fetchurl {
      url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_34.snap";
      sha256 = "sha256-Dna9yFgP7JeQLAeZWvSZ+eSMX2yQbX2/+mX0QC22lYY=";
    };

    buildInputs = with final; [squashfsTools];

    unpackPhase = ''
      unsquashfs -dest . $src
    '';

    installPhase = ''
      install -vD chromium-ffmpeg-${version}/chromium-ffmpeg/libffmpeg.so $out/lib/libffmpeg.so
    '';
  });
```
