From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux 5.15
Date: Tue, 02 Nov 2021 19:31:56 +0000
Message-ID: <144079.c958104043@nixpkgs.nixlore.dev>
In-Reply-To: <144079@nixpkgs.nixlore.dev>
References: <144079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144079#issuecomment-958104043
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Linux 5.15 starting using the `-Wfatal-errors` flag which causes the ENA (used on Amazon AWS images) module to fail building.
    
    ❯ nix log /nix/store/2dijr7vb3qlmjx42y8xadhhdcsa5q1py-ena-2.5.0-5.15.drv
    @nix { "action": "setPhase", "phase": "unpackPhase" }
    unpacking sources
    unpacking source archive /nix/store/hr7q45xf00xd50209lv1m4van6d8kn1d-source
    source root is source
    @nix { "action": "setPhase", "phase": "patchPhase" }
    patching sources
    @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
    updateAutotoolsGnuConfigScriptsPhase
    @nix { "action": "setPhase", "phase": "configurePhase" }
    configuring
    @nix { "action": "setPhase", "phase": "buildPhase" }
    building
    build flags: SHELL=/nix/store/b9kazb4rcz4mm7am51c8zbzqxl4dycr1-bash-5.1-p8/bin/bash
    make -C /nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/build M=/build/source/kernel/linux/ena modules
    make[1]: Entering directory '/nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/build'
      CC [M]  /build/source/kernel/linux/ena/ena_netdev.o
      CC [M]  /build/source/kernel/linux/ena/ena_ethtool.o
    /build/source/kernel/linux/ena/ena_ethtool.c:1072:19: error: initialization of 'int (*)(struct net_device *, struct ethtool_coalesce *, struct kernel_ethtool_co>
     1072 |  .get_coalesce  = ena_get_coalesce,
          |                   ^~~~~~~~~~~~~~~~
    compilation terminated due to -Wfatal-errors.
    cc1: some warnings being treated as errors
    make[2]: *** [/nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/source/scripts/Makefile.build:277: /build/source/kernel/linux/ena/en>
    make[1]: *** [/nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/source/Makefile:1868: /build/source/kernel/linux/ena] Error 2
    make[1]: Leaving directory '/nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/build'
    make: *** [Makefile:40: all] Error 2
    lines 1-26/26 (END)...skipping...
    @nix { "action": "setPhase", "phase": "unpackPhase" }
    unpacking sources
    unpacking source archive /nix/store/hr7q45xf00xd50209lv1m4van6d8kn1d-source
    source root is source
    @nix { "action": "setPhase", "phase": "patchPhase" }
    patching sources
    @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
    updateAutotoolsGnuConfigScriptsPhase
    @nix { "action": "setPhase", "phase": "configurePhase" }
    configuring
    @nix { "action": "setPhase", "phase": "buildPhase" }
    building
    build flags: SHELL=/nix/store/b9kazb4rcz4mm7am51c8zbzqxl4dycr1-bash-5.1-p8/bin/bash
    make -C /nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/build M=/build/source/kernel/linux/ena modules
    make[1]: Entering directory '/nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/build'
      CC [M]  /build/source/kernel/linux/ena/ena_netdev.o
      CC [M]  /build/source/kernel/linux/ena/ena_ethtool.o
    /build/source/kernel/linux/ena/ena_ethtool.c:1072:19: error: initialization of 'int (*)(struct net_device *, struct ethtool_coalesce *, struct kernel_ethtool_co>
     1072 |  .get_coalesce  = ena_get_coalesce,
          |                   ^~~~~~~~~~~~~~~~
    compilation terminated due to -Wfatal-errors.
    cc1: some warnings being treated as errors
    make[2]: *** [/nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/source/scripts/Makefile.build:277: /build/source/kernel/linux/ena/en>
    make[1]: *** [/nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/source/Makefile:1868: /build/source/kernel/linux/ena] Error 2
    make[1]: Leaving directory '/nix/store/dqrxrsf208j3f63xrz3wlvv1dsd3bqx2-linux-5.15-dev/lib/modules/5.15.0/build'
    make: *** [Makefile:40: all] Error 2
