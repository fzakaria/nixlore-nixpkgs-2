From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pipewire: 0.3.16 -> 0.3.17
Date: Sun, 29 Nov 2020 18:33:16 +0000
Message-ID: <105362.c735435993@nixpkgs.nixlore.dev>
In-Reply-To: <105362@nixpkgs.nixlore.dev>
References: <105362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105362#issuecomment-735435993
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've added some more stuff:
 - pipewire looks in `/etc` for configuration instead of `${pipewire}/etc` (the `with-*` files were ignored because of this)
 - The nixos module generates a `pipewire.conf` file.  It's ugly that we copy parts of the example configuration file, but at least we can add arguments to `pipewire-media-session` now.
 - alsamixer works with pipewire now, as suggested by @ilya-fedin.

On the positive side, mSBC seems to work now.  (It's really fragile and you have to restart hsphfpd a few times, but hopefully that'll get better over time.)  I'm using the following configuration:
```nix
{ hardware.bluetooth.hsphfpd.enable = true;

  services.pipewire = {
    enable = true;
    mediaSessionExtraArguments = [ "-p" "bluez5.msbc-support=true" ];
    alsa.enable = true;
    jack.enable = true;
    pulse.enable = true;
  }; }
```

cc @collares (you were commenting on the pipewire bluetooth issue)
