From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: increase silent timeout to 14400s (4h)
Date: Mon, 05 Jul 2021 09:02:01 +0000
Message-ID: <129273.r698956247@nixpkgs.nixlore.dev>
In-Reply-To: <129273@nixpkgs.nixlore.dev>
References: <129273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129273#pullrequestreview-698956247
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've noticed this [long-term](https://hydra.nixos.org/job/nixpkgs/trunk/firefoxPackages.firefox.aarch64-linux/all) problem before.  This PR is cheap, so why not try it, but I'm not sure it will really help. (I can't quickly confirm that the attribute will even get picked up, but that's not what I meant.)

The problem always seems to happen during the step when libxul is being linked; IIRC that part consumes lots of memory, so I suspect the cause might be memory pressure.  I mean, two hours to perform the linking should be orders of magnitude more than necessary unless something is very wrong there.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
