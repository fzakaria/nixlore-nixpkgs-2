From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch `bluez` to fix device disconnecting issues.
Date: Wed, 21 Apr 2021 06:46:38 +0000
Message-ID: <117663.c823820419@nixpkgs.nixlore.dev>
In-Reply-To: <117663@nixpkgs.nixlore.dev>
References: <117663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117663#issuecomment-823820419
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JFYI: this is the new *unreleased* version of firmware with the fix for disconnects

```nix
    (firmwareLinuxNonfree.overrideAttrs (oldAttrs: rec {
      outputHash = "sha256-97dh9N6KHmK1TfMU0EaNPfZ1Mx7zm/Y3lAfASUSxzXM=";
      src = pkgs.fetchgit {
        url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git";
        rev = "73144e02dcff54529ab42d951de682740d204180";
        sha256 = "sha256-6VYtF7MbsCcPFmmOJCapQs9kHZNPRQ9HFZBhTaE2ecE=";
      };
    }))
```
