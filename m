From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tiledb: 2.3.3 -> 2.8.3, spdlog: 1.10.0 -> 1.11.0, spdlog_0: remove
Date: Sat, 25 Mar 2023 20:55:07 +0000
Message-ID: <222632.c1483920059@nixpkgs.nixlore.dev>
In-Reply-To: <222632@nixpkgs.nixlore.dev>
References: <222632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222632#issuecomment-1483920059
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparison with a recent Hydra nixkgs:trunk [evaluation](https://hydra.nixos.org/eval/1792558):

> 59 packages failed to build:
>    * irods
>    * irods-icommands

fail

>    * lizardfs

not built on Hydra

>    * mapcache

**succeeds** only on Darwin, fails on Linux

>    * openroad

**succeeds**

>    * perl534Packages.Tirex
>    * perl534Packages.Tirex.devdoc
>    * perl536Packages.Tirex
>    * perl536Packages.Tirex.devdoc

fail

>    * poac

**succeeds**

>    * pynitrokey
>    * pynitrokey.dist

not built

>    * python310Packages.cartopy
>    * python310Packages.cartopy.dist

fail

>    * python310Packages.qiskit
>    * python310Packages.qiskit-aer
>    * python310Packages.qiskit-aer.dist
>    * python310Packages.qiskit-finance
>    * python310Packages.qiskit-finance.dist
>    * python310Packages.qiskit-ibmq-provider
>    * python310Packages.qiskit-ibmq-provider.dist
>    * python310Packages.qiskit-ignis
>    * python310Packages.qiskit-ignis.dist
>    * python310Packages.qiskit-nature
>    * python310Packages.qiskit-nature.dist
>    * python310Packages.qiskit-optimization
>    * python310Packages.qiskit-optimization.dist
>    * python310Packages.qiskit.dist
>    * python310Packages.rlax
>    * python310Packages.rlax.dist
>    * python310Packages.tiledb
>    * python310Packages.tiledb.dist

not built

>    * worldengine-cli (python310Packages.worldengine)
>    * worldengine-cli.dist (python310Packages.worldengine.dist)

fail due to failing dependency

>    * python311Packages.cartopy
>    * python311Packages.cartopy.dist

fail

>    * python311Packages.pc-ble-driver-py
>    * python311Packages.pc-ble-driver-py.dist

not built

>    * python311Packages.plotnine
>    * python311Packages.plotnine.dist
>    * python311Packages.python-mapnik
>    * python311Packages.python-mapnik.dist

fail for python311

>    * python311Packages.qiskit-aer
>    * python311Packages.qiskit-aer.dist
>    * python311Packages.qiskit-finance
>    * python311Packages.qiskit-finance.dist
>    * python311Packages.qiskit-ibmq-provider
>    * python311Packages.qiskit-ibmq-provider.dist
>    * python311Packages.qiskit-ignis
>    * python311Packages.qiskit-ignis.dist
>    * python311Packages.qiskit-nature
>    * python311Packages.qiskit-nature.dist
>    * python311Packages.qiskit-optimization
>    * python311Packages.qiskit-optimization.dist
>    * python311Packages.tiledb
>    * python311Packages.tiledb.dist

not built

>    * python311Packages.worldengine
>    * python311Packages.worldengine.dist

fail due to failing dependency

>    * t-rex

fail

Those pkgs which succeed on Hydra but fail with the new spdlog are:
* mapcache (succeeds only on Darwin): cross compilation from x86_64-linux to x86_64-darwin doesn't work. I can't verify myself whether it still builds under Darwin.
* openroad: difficult for me to figure out the cause, upstream doesn't do releases, uses submodules and subdirectories that fetch more sources from elsewhere.
* ~poac~: repaired, it was a conflict of fmt_8 (poac) and fmt_9 (spdlog) used simultaneously; I removed the duplicate fmt from poac, but maybe someone has a better idea.
