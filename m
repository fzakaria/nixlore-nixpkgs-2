From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Wed, 26 Jun 2024 19:16:43 +0000
Message-ID: <256230.c2192460154@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-2192460154
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This time around Ofborg dismisses `passthru.tests` (in bulk) based on licenses rather than `requiredSystemFeatures`. There are precedents for this already in Nixpkgs, e.g. `python3Packages.jax.tests`, so I'm not going to delay anymore. Properly resolving this depends either on https://github.com/NixOS/ofborg/issues/678 or on https://github.com/NixOS/ofborg/pull/644

```
❯ nix build --impure .#blender.tests.tester-cudaAvailable.gpuCheck -L # --impure is for the global allowUnfreePredicate
test-cuda> Blender 4.1.1
test-cuda> could not get a list of mounted file-systems
test-cuda> CUDA is available
test-cuda> Blender quit
```

🚅 🚄 🚄
