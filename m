From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 17 Nov 2020 16:15:32 +0000
Message-ID: <100655.c729035573@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-729035573
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are making a FHS environment exist for Steam's benefit *anyway*, I would recommend making sure `/bin/bash` (and `/bin/sh`, and other commonly-hard-coded paths) exist there. Even if pressure-vessel doesn't need that path, games that run in the `LD_LIBRARY_PATH` runtime will very frequently hard-code it.

If you change the `#!/bin/bash` scripts in `SteamLinuxRuntime_soldier` and `SteamLinuxRuntime_soldier/pressure-vessel/bin` to `#!/usr/bin/env bash`, does that get you further?

I'm mostly interested in having @moben run the command I posted, because they seem to have a suitably large tower of workarounds to be closer to being able to find the root cause. If other people are not using the same configuration as @moben then there's a risk that we will be spending time debugging things that @moben already knows about, which is time that I cannot really afford to spend.
