From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.4
Date: Thu, 05 Nov 2020 23:48:25 +0000
Message-ID: <101873.c722710053@nixpkgs.nixlore.dev>
In-Reply-To: <101873@nixpkgs.nixlore.dev>
References: <101873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101873#issuecomment-722710053
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update slither-analyzer from 0.6.12 to 0.6.13 in case that helped, but building fails with:
```
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/slither-analyzer-0.6.13/dist /build/slither-analyzer-0.6.13
Processing ./slither_analyzer-0.6.13-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement crytic-compile>=0.1.9 (from slither-analyzer==0.6.13) (from versions: none)
ERROR: No matching distribution found for crytic-compile>=0.1.9 (from slither-analyzer==0.6.13)
builder for '/nix/store/0gk7vxrf3l8y7j3hra2q4jr3ly1zdkxj-python3.8-slither-analyzer-0.6.13.drv' failed with exit code 1
error: build of '/nix/store/0gk7vxrf3l8y7j3hra2q4jr3ly1zdkxj-python3.8-slither-analyzer-0.6.13.drv' failed
nix-env --show-trace -f "$nixpkgs" -iA slither-analyzer  0.72s user 0.12s system 23% cpu 3.579 total
```

I'm not familiar with how Nix wraps over pip, and I don't see crytic anywhere in nixpkgs so I suppose it's coming directly from the pip configuration of slither-analyzer, which doesn't make me optimistic about fixing it without digging into the upstream code.
