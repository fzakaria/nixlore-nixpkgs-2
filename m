From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Wed, 17 Nov 2021 12:35:05 +0000
Message-ID: <138741.c971538458@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-971538458
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I considered proposing `batch` as a default value for `nix.daemonCPUSchedPolicy` since builds are non‐interactive and might benefit from longer time slices and the resulting improved caching.

To test this hypothesis, I built `linuxPackages_latest.kernel-5.15.2` a number of times on my machine (Intel Core i7-11850H, 64 GiB RAM) with the other and batch policies. The build times varied only by a few seconds between the two (for a total build time of around 26 minutes).

These results may have however been confounded by a few factors specific to my machine. Apart from the large CPU cache and relatively fast RAM, I use a kernel with a custom hardening config, run builds in a tmpfs and most of the CPU cores are designated as full dynticks CPUs.
