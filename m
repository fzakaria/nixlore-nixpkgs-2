From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Thu, 22 Sep 2022 07:50:31 +0000
Message-ID: <153343.c1254656444@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-1254656444
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround:
```nix
  programs.ccache.enable = true;
  programs.ccache.cacheDir = "/opt/ccache";
  programs.ccache.packageNames = [ "linuxPackages_5_19.kernel" ];
  nix.settings.extra-sandbox-paths = [ "/opt/ccache" ];

  nixpkgs.overlays = [
    (self: prev: {
      kernel_cache = (prev.linuxPackages_5_19.kernel.override {
        stdenv = self.ccacheStdenv;
        buildPackages = prev.buildPackages // {
          stdenv = self.ccacheStdenv;
        };
      }).overrideDerivation (attrs: {
        preConfigure = ''
          export NIX_CFLAGS_COMPILE="$(echo "$NIX_CFLAGS_COMPILE" | sed -e "s/-frandom-seed=[^-]*//")"
        '';
      });
    })
  ];

  boot = {
    kernelPackages =  pkgs.linuxPackagesFor pkgs.kernel_cache;
    kernelPatches = [
      {
        name = "fix-something";
        patch = /opt/linux_5_19_9/linux.patch;
        extraConfig = ''
        '';
      }
    ];
  };
```

`programs.ccache.packageNames` don't override buildPackages.stdenv ;(
And next problem is `frandom-seed` soo we need trim it - https://github.com/NixOS/nixpkgs/issues/109033 https://github.com/ccache/ccache/issues/1002
