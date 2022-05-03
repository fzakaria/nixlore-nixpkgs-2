From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 03 May 2022 18:24:46 +0000
Message-ID: <165188.c1116419441@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1116419441
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done tests on Intel+NVIDIA laptop (also with finegrained power management) and 1600x900 monitor. 

Base Nixpkgs are from the stable channel at `21.11.337311.fd3e33d696b` version. NVIDIA driver version is `510.60.02`. The `nvidia.nix` is cherry-picked from the latest `master` revision and patched upon. 

Xrandr detects the monitor automatically, gets nicer display modes rather than `intel-virtual-output`, and displays 1600x900 nice and pretty lag-less. 

It wakes up properly after sleep (tested by closing the lid and opening it back), and does **not** reset Xorg when unplugging, so it could be the AMD-related issue.

Though, it does hard Xorg reset when I change xrandr settings, like moving the external display `above` the laptop's or even turning it off. It doesn't apply settings after the reset either (yet it turns the display off if you've unplugged it before the reset). Arandr works whether you configure the display set **before** turning the external display on, so it seems to bearable to use.

It's probably the Xorg bug, as it leaves a segfault [core dump](https://gist.github.com/chekoopa/e2681da3eb6399cbf4f69eae31e781a3) on the reset.

Can't tell about power efficiency, would test it later (I've used offload mode without it before). So I would test the behavior without `finegrained`.

UPD: funnily enough, when the external display is connected, Xorg crashes on shutdown and softlocks it. So I need to test it with a fresher Xorg. Perhaps.

UPD2: power management options don't affect the behavior. Also, using `auto` and `above` simultaneously do not crash Xorg. `off` does it always, still.
