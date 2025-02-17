From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 17 Feb 2025 16:27:25 +0000
Message-ID: <225743.c2663588420@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2663588420
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And at this time what's the correct (or expected) way of utilizing the IPU6 MIPI camera? The in-nixpkgs module hardware.ipu6 with v4l2-relayd no more works on latest kernel module.

It turns out that everything is finally working smoothly with the newest patch. Let's thank the great work by @jwrdegoede!
```
  boot.kernelPackages = pkgs.linuxPackages_latest.extend ( self: super: {
    ipu6-drivers = super.ipu6-drivers.overrideAttrs (
        final: previous: rec {
          src = builtins.fetchGit {
            url = "https://github.com/intel/ipu6-drivers.git";
            ref = "master";
            rev = "b4ba63df5922150ec14ef7f202b3589896e0301a";
          };
          patches = [
            "${src}/patches/0001-v6.10-IPU6-headers-used-by-PSYS.patch"
          ] ;
        }
    );
  } );

```
