From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build EBPF module for opensnitch, at present selecting the ebpf monitor method fails.
Date: Tue, 02 May 2023 15:40:42 +0000
Message-ID: <227294.c1531696550@nixpkgs.nixlore.dev>
In-Reply-To: <227294@nixpkgs.nixlore.dev>
References: <227294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227294#issuecomment-1531696550
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny Thanks for the followup.

Offhand, the location in the opensnitch project dir structure makes perfect sense.

Looking around, I see I think a good representative example of a third party kernel module, and its inclusion in a nixpkg project. Take a look at:

```nixos/modules/programs/droidcam.nix```

```pkgs/os-specific/linux/v4l2loopback/default.nix```

Finally you will be able to see that kernel modules get added to: ```pkgs/top-level/linux-kernels.nix``` instead of ```pkgs/top-level/all-packages.nix```

Of special note is the use of ```kernel.moduleBuildDependencies``` as a native build dependency.

My confusion with all of this is that even though we are buliding an ebpf module, we are not loading it into the kernel config using ```boot.kernelModules``` , this ebpf module is called by the opensnitch application at run time. Maybe you can take a look at some of the stuff above and let me know.
