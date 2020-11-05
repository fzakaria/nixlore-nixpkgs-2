From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.6.8 -> 0.7.4
Date: Thu, 05 Nov 2020 20:22:44 +0000
Message-ID: <101873.c722622599@nixpkgs.nixlore.dev>
In-Reply-To: <101873@nixpkgs.nixlore.dev>
References: <101873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101873#issuecomment-722622599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now solc builds but something depending on it not.

```
cannot build on 'ssh://server7': cannot connect to 'server7': bash: nix-store: command not found
waiting for locks or build slots...
builder for '/nix/store/cdv2vz4m69cmp6yb94hwwkhyvzgg036v-python3.7-slither-analyzer-0.6.12.drv' failed with exit code 1; last 10 log lines:
  adding 'slither_analyzer-0.6.12.dist-info/top_level.txt'
  adding 'slither_analyzer-0.6.12.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/slither-analyzer-0.6.12/dist /build/slither-analyzer-0.6.12
  Processing ./slither_analyzer-0.6.12-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement pysha3>=1.0.2 (from slither-analyzer==0.6.12) (from versions: none)
  ERROR: No matching distribution found for pysha3>=1.0.2 (from slither-analyzer==0.6.12)
builder for '/nix/store/igmwgnd3pd2mqxj64y7dl2f8xvjwa260-python3.8-slither-analyzer-0.6.12.drv' failed with exit code 1; last 10 log lines:
  adding 'slither_analyzer-0.6.12.dist-info/top_level.txt'
  adding 'slither_analyzer-0.6.12.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/slither-analyzer-0.6.12/dist /build/slither-analyzer-0.6.12
  Processing ./slither_analyzer-0.6.12-py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement crytic-compile>=0.1.8 (from slither-analyzer==0.6.12) (from versions: none)
  ERROR: No matching distribution found for crytic-compile>=0.1.8 (from slither-analyzer==0.6.12)
cannot build derivation '/nix/store/yd7cnpp5dvx6zyaalmnjsyyh3zid8q2c-env.drv': 2 dependencies couldn't be built
```

Fixed in #102966
