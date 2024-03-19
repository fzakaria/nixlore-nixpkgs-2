From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Tue, 19 Mar 2024 12:48:52 +0000
Message-ID: <232458.c2007088788@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-2007088788
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`nsys`:
```
$ nix shell --impure --expr 'with builtins; with import (getFlake github:mcwitt/nixpkgs/fix/nsight_systems) { config = { allowUnfree = true; cudaSupport = true; }; }; cudaPackages.nsight_systems' --command 'nsys' 
```
runs as expected, but `nsys-ui`:
```
$ nix shell --impure --expr 'with builtins; with import (getFlake github:mcwitt/nixpkgs/fix/nsight_systems) { config = { allowUnfree = true; cudaSupport = true; }; }; cudaPackages.nsight_systems' --command 'nsys-ui'
Warning: Failed to get OpenGL version. OpenGL version 2.0 or higher is required.
OpenGL version is too low (0). Falling back to Mesa software rendering.
/nix/store/iqjvhbs6zi51rly82nim489dpxqsslry-nsight_systems-2023.2.3.1004-bin/nsight-systems/2023.2.3/host-linux-x64/nsys-ui: line 52: 216469 Segmentation fault      "$NV_AGORA_PATH/CrashReporter" --hide-stack "NVIDIA Nsight Systems" "NsightSystems" "2023.2.3 (Build 2023.2.3.1004-33186433v0)" "$NV_QUADD_PATH" "$@"
```

I'm in a [WSL2 environment](https://github.com/nix-community/NixOS-WSL), however.
