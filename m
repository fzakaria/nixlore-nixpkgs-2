From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.arrow
Date: Sun, 02 Jul 2023 07:17:02 +0000
Message-ID: <241026.c1616417745@nixpkgs.nixlore.dev>
In-Reply-To: <241026@nixpkgs.nixlore.dev>
References: <241026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241026#issuecomment-1616417745
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can help explain what's happening but don't know the best solution in this case. TLDR: This issue is not present in the `nixpkgs-unstable` channel, because `rPackages.arrow` was updated to 12.0.0 in https://github.com/NixOS/nixpkgs/pull/234958. A way to fix this is to track `nixpkgs-unstable` instead of `nixos-23.05`. More information about channels [here](https://nixos.wiki/wiki/Nix_channels).

This happened when `arrow-cpp` was updated to 12.0.0 in https://github.com/NixOS/nixpkgs/pull/229356. It includes a breaking change in https://github.com/apache/arrow/issues/15280 which moved the `arrow/compute/exec/` directory. I guess this was only fixed when `rPackages.arrow` was updated as well a month later. I suppose the branch off point for NixOS 23.05 was between these two events.

I don't know what the backporting policy is for R packages.

/cc R team @bcdarwin @jbedo
