From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kooha: add videocrop and pipewire gst plugins to buildInputs
Date: Sat, 29 Jan 2022 07:17:27 +0000
Message-ID: <156761.c1024854701@nixpkgs.nixlore.dev>
In-Reply-To: <156761@nixpkgs.nixlore.dev>
References: <156761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156761#issuecomment-1024854701
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing.

With the package as-is on master, recording MKV (video and audio) in "Capture a selection of screen" mode works for me on Wayland with Pipewire. However MP4 and webm fail due to missing x264enc. If I add `gst_all_1.gst-plugins-ugly` that resolves that issue. Adding `gst_all_1.gst-plugins-good` as you have done here does not resolve the error for me. Maybe we're testing different cases and/or have different setups.

Either way I suggest adding `gst_all_1.gst-plugins-ugly`.

As for the problem you're trying to solve, can you let me know how to repro? Here's my current audio setup. Maybe it's the Pulseaudio emulation being enabled that causes me to not see the problem you're trying to resolve?

```nix
{
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
```
