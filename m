From: "ThoFrank" <ThoFrank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia-X11 build fails on 22.05 with kernel 6.0
Date: Fri, 14 Oct 2022 08:17:02 +0000
Message-ID: <195654.c1278655123@nixpkgs.nixlore.dev>
In-Reply-To: <195654@nixpkgs.nixlore.dev>
References: <195654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195654#issuecomment-1278655123
X-GitHub-Login: ThoFrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the automated backport failed here #192185 I opened up a manual backport here #195843. Nixpkgs-review built most of the packages however there was one weird error.
I don't know what I could do to fix that. Any help would be welcome @jonringer 

    error: builder for '/nix/store/v74gmplfv81l1zcbhmz88l0z68hmmhaj-linux-6.0.drv' failed with exit code 2;
           last 10 log lines:
           >   BTF [M] sound/x86/snd-hdmi-lpe-audio.ko
           >   BTF [M] sound/virtio/virtio_snd.ko
           >   BTF [M] sound/xen/snd_xen_front.ko
           >   BTF [M] virt/lib/irqbypass.ko
           > buildPhase completed in 10 minutes 12 seconds
           > installing
           > install flags: SHELL=/nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash O=\$\(buildRoot\) CC=/nix/store/ykcrnkiicqg1pwls9kgnmf0hd9qjqp4x-gcc-wrapper-11.3.0/bin/cc HOSTCC=/nix/store/ykcrnkiicqg1pwls9kgnmf0hd9qjqp4x-gcc-wrapper-11.3.0/bin/cc ARCH=x86_64 pkgconfigdir=/nix/store/dnvg3kj4c5663cgflkj4avs9k6yiir8h-linux-6.0-dev/lib/pkgconfig m4datadir=/nix/store/dnvg3kj4c5663cgflkj4avs9k6yiir8h-linux-6.0-dev/share/aclocal aclocaldir=/nix/store/dnvg3kj4c5663cgflkj4avs9k6yiir8h-linux-6.0-dev/share/aclocal INSTALLKERNEL=/nix/store/8lsc3nrizh9212ym6mkpdj14m5hi2mph-installkernel INSTALL_PATH=\$\(out\) INSTALL_MOD_PATH=\$\(out\) -j32 install
           >   INSTALL /nix/store/m69r1ghqwgg7ybx5xpvq6ilb66azlgjb-linux-6.0
           > /nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16/bin/bash: ../scripts/install.sh: /nix/store/9zm6br2ri10a0b71dll2wrim5bnhg6b6-bash-5.1-p16sh: bad interpreter: No such file or directory
           > make: *** [../arch/x86/Makefile:281: install] Error 126
           For full logs, run 'nix log /nix/store/v74gmplfv81l1zcbhmz88l0z68hmmhaj-linux-6.0.drv'.
    error: 1 dependencies of derivation '/nix/store/wgm0qkhpf98laddhi8kv37cpjjp6j6ql-nvidia-x11-515.76-6.0.drv' failed to build
    error: 1 dependencies of derivation '/nix/store/09wv4iaji6a2vkh3bymwf656387v2i4a-review-shell.drv' failed to build
    
    Link to currently reviewing PR:
    https://github.com/NixOS/nixpkgs/pull/195843
    
    4 packages marked as broken and skipped:
    linuxKernel.packages.hardkernel_4_14.nvidia_x11 linuxKernel.packages.linux_testing_bcachefs.nvidia_x11 linuxPackages_hardkernel_latest.nvidia_x11 linuxPackages_testing_bcachefs.nvidia_x11
    
    1 package failed to build:
    linuxPackages_latest-libre.nvidia_x11
    
    31 packages built:
    bottles bumblebee geekbench geekbench4 gl-gsync-demo gwe linuxKernel.packages.linux_4_14.nvidia_x11 linuxPackages_4_14_hardened.nvidia_x11 linuxKernel.packages.linux_4_19.nvidia_x11 linuxPackages_4_19_hardened.nvidia_x11 linuxKernel.packages.linux_4_9.nvidia_x11 linuxKernel.packages.linux_5_10.nvidia_x11 linuxPackages_5_10_hardened.nvidia_x11 linuxPackages.nvidia_x11 linuxPackages_hardened.nvidia_x11 linuxKernel.packages.linux_5_19.nvidia_x11 linuxKernel.packages.linux_5_19_hardened.nvidia_x11 linuxKernel.packages.linux_5_4.nvidia_x11 linuxPackages_latest.nvidia_x11 linuxPackages-libre.nvidia_x11 linuxPackages_lqx.nvidia_x11 linuxPackages_xanmod.nvidia_x11 linuxPackages_xanmod_latest.nvidia_x11 linuxPackages_xanmod_tt.nvidia_x11 linuxPackages_zen.nvidia_x11 mangohud monitor nvfancontrol primus psensor xpraWithNven
