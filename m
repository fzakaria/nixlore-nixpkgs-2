From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Tue, 10 Nov 2026 04:39:51 +0000
Message-ID: <259405.c6759151559@nixpkgs.nixlore.dev>
In-Reply-To: <259405@nixpkgs.nixlore.dev>
References: <259405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405#issuecomment-6759151559
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vifino My LLM points out that this PR actually made the clock error at boot up to 30x worse, namely:

* It enables `rtcfile` + `rtcautotrim 30` to estimate the RTC drift, but doesn't pass the `-s` flag to `chronyd` (which the Arch Wiki example uses for exactly this), so the drift estimate is unused at boot.
* The default `autotrimThreshold = 30` seconds allows the RTC to drift up to 30 seconds, which is far more than with the original behaviour of `save-hwclock` (which limited the error to ~1 second if the machine hadn't been off for long).

So it went against the goal of

> best for both long-running servers

On my NixOS 25.11 server with 30 days uptime, this caused the RTC to be 4 s off after a reboot, because the RTC was never corrected during uptime or at shutdown.

---

Separate issue:
Chronyd's `initstepslew` then also failed (`Could not resolve address of initstepslew server`, because DNS was not up yet). Thus chrony only slewed, so the clock was corrected slowly; Ceph reported `MON_CLOCK_SKEW` (`clock skew 4.02125s > max 0.05s`) for ~1.5 minutes.
The `makestep` option from PR

* #482959

mitigates this slow correction, but the `-s` is still fundamentally missing.
