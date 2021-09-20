From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `config.boot.kernelPackages` seemingly ignores nvidia driver override attempts
Date: Mon, 20 Sep 2021 10:28:49 +0000
Message-ID: <128895.c922802621@nixpkgs.nixlore.dev>
In-Reply-To: <128895@nixpkgs.nixlore.dev>
References: <128895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128895#issuecomment-922802621
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug still actual for me too.

The following does not works as expected:
```nix
nixpkgs.overlays = [
    (self: super: {
      linuxPackages_5_14 = super.linuxPackages_5_14.extend (self: super: rec {
        nvidiaPackages = super.nvidiaPackages // {
          legacy_390 = super.nvidiaPackages.legacy_390.overrideDerivation (attrs: {
            patches = attrs.patches ++ [
              ./nvidia-legacy-390/buildfix_kernel_5.13.patch
              ./nvidia-legacy-390/buildfix_kernel_5.14.patch
            ];
          });
        };
        nvidia_x11_legacy390 = nvidiaPackages.legacy_390;
      });
    })
  ];
```
Patches does not applied when building.
