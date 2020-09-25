From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio fails to start on nixos-unstable with linuxPackages_latest.
Date: Fri, 25 Sep 2020 17:43:03 +0000
Message-ID: <95243.c699062864@nixpkgs.nixlore.dev>
In-Reply-To: <95243@nixpkgs.nixlore.dev>
References: <95243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95243#issuecomment-699062864
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following makes pulseaudio work:

```nix
{
  hardware.pulseaudio.package = pkgs.pulseaudioFull.override {
    alsaLib = pkgs.alsaLib.override {
      alsa-ucm-conf = pkgs.alsa-ucm-conf.overrideAttrs (old: rec {
        name = "alsa-ucm-conf-${version}";
        version = "4626beb75442e7de81ccb71a8bf34c85976b9dc1";

        src = pkgs.fetchFromGitHub {
          owner = "alsa-project";
          repo = "alsa-ucm-conf";
          rev = "4626beb75442e7de81ccb71a8bf34c85976b9dc1";
          hash = "sha256:11gpfnilrbhpzh26r23jxvp7fsk361pxk5l7cbl3xk4pimpnnsbb";
        };
      });
    };
  };
}
```

It seems an update to the ucm configuration used by the alsaLib package caused the issue (presumably #83155). It's fixed on alsa-ucm-conf master. However, rebuilding every application that depends on `alsaLib` takes time, so as a workaround I'm using `boot.kernelParams = [ "snd_hda_intel.dmic_detect=0" ]`.
