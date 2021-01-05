From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: documentation.info.enable broken
Date: Tue, 05 Jan 2021 19:49:58 +0000
Message-ID: <107216.c754860025@nixpkgs.nixlore.dev>
In-Reply-To: <107216@nixpkgs.nixlore.dev>
References: <107216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107216#issuecomment-754860025
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after using breakpointHook and cntr on texinfo, because I wanted to run the test suite as it has a test case for what happens with the `*.info.gz`, I noticed that my sandbox didn't have `/bin/sh`.  Dropping https://github.com/worldofpeace/nixpkgs/commit/d449e65b3178dce35df73ce785832d8f7833bc0a made `/bin/sh` return.
```
 nix show-config | grep sandbox-paths                                        ~
sandbox-paths = /bin/sh=/nix/store/bx800wdaqjf5k5346xkvcbc8ss9bmqnp-busybox-1.31.1-x86_64-unknown-linux-musl/bin/busybox
```

So if anyone ever gets highly confusing errors it seemed that inspecting that my build sandbox was okay was necessary.
