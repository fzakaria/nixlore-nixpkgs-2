From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] nixos/hardware/hackrf: new module
Date: Mon, 07 Feb 2022 04:18:17 +0000
Message-ID: <158097.c1031057354@nixpkgs.nixlore.dev>
In-Reply-To: <158097@nixpkgs.nixlore.dev>
References: <158097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158097#issuecomment-1031057354
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with real device reveal permission error.
hackrf_info output:
```
hackrf_info version: unknown
libhackrf version: unknown (0.6)
Found HackRF
Index: 0
hackrf_open() failed: Input/Output Error (-1000)
```

gqrx also exit with ```Failed to open HackRF device (-1000) Access denied (insufficient permissions)
Please select another device.```

What I've done. My config:
```
    hardware.hackrf.enable = true;
    users.users.{myUserName}.extraGroups = [ "plugdev" ];

    environment.systemPackages = with pkgs; [
        hackrf
        gqrx
        gnuradio
        gnss-sdr
    ];
```
Then, under root, I issued 
```
nixos-rebuild -I nixpkgs=https://github.com/nixos/nixpkgs/tarball/backport-152770-to-release-21.11 test
```
