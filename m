From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n2n: init at 2.8
Date: Sun, 11 Jul 2021 16:52:10 +0000
Message-ID: <129914.c877831346@nixpkgs.nixlore.dev>
In-Reply-To: <129914@nixpkgs.nixlore.dev>
References: <129914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129914#issuecomment-877831346
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `autoreconfHook` doesn't run the `autogen.sh` script and thus complains about a missing `configure.ac`:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wwp6jff7br0yksyi9cakswla8rjdh66y-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching script interpreter paths in autogen.sh
autogen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/x0dcb2rxlzf32g0ddfkqqz1sfcyx4yay-bash-4.4-p23/bin/bash"
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: error: 'configure.ac' is required
```
I'm still in favor of just running the supplied `autogen.sh`. @SuperSandro2000 What is your approach to fixing this while still using `autoreconfHook`?
