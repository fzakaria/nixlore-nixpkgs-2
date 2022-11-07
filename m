From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: 0.20.31 -> 0.20.32
Date: Mon, 07 Nov 2022 14:49:39 +0000
Message-ID: <199882.r1170537817@nixpkgs.nixlore.dev>
In-Reply-To: <199882@nixpkgs.nixlore.dev>
References: <199882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199882#pullrequestreview-1170537817
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested the build, the output of the failing `rare` package is as follows:

```
error: builder for '/nix/store/9hj85w8yc8gxlfl2yi0y0z9snprg8a8p-rare-1.9.3.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > glibPreInstallPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./Rare-1.9.2-py3-none-any.whl
       > Requirement already satisfied: wheel in /nix/store/glvk3ksscl7q7ln19jhf36fq50523071-python3.10-wheel-0.37.1/lib/python3.10/site-packages (from Rare==1.9.2) (0.37.1)
       > ERROR: Could not find a version that satisfies the requirement legendary-gl==0.20.30 (from rare) (from versions: none)
       > ERROR: No matching distribution found for legendary-gl==0.20.30
       > 
       For full logs, run 'nix log /nix/store/9hj85w8yc8gxlfl2yi0y0z9snprg8a8p-rare-1.9.3.drv'.
error: 1 dependencies of derivation '/nix/store/vwgahk827vxdmbjla67pnbh46qrscym7-review-shell.drv' failed to build
1 package failed to build:
rare
```

It seems this error happens because `rare` looks for a specific `legendary-gl` version, it's already been updated to look for 0.20.31 upstream; so it should be safe to merge. But I'd like to know your opinion, @WolfangAukang .
