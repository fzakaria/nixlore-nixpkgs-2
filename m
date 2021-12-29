From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Wed, 29 Dec 2021 17:41:53 +0000
Message-ID: <151902.c1002705884@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1002705884
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium also broke, definitely a blocker then:

```sh
$ chromium --verbose --enable-features=UseOzonePlatform --ozone-platf
orm=wayland
interface 'wl_output' has no event 4
[1229/184110.716325:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, 'chromium --verbose --enable-fea…' terminated by signal SIGTRAP (Trace or breakpoint trap)
$ rwhich chromium
/nix/store/ds5pnbnjhdb96azyisgmkikhw0g0c65q-chromium-96.0.4664.110/bin/chromium
```

Currently looking if I can get the master of another wlroots compositor to work to confirm this is indeed a wlroots bug.
