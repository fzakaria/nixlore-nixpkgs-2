From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sat, 26 Aug 2023 19:08:29 +0000
Message-ID: <248547.c1694483649@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1694483649
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make this patch *opt-in* (off-by-default for `pkgs.glibc` -- you can add a `pkgs.glibc-with-fallback` if you like).

This is really great work, but enabling it system-wide for all nixpkgs users simply doesn't make sense from a risk/reward perspective.  Especially now that you have added a path parser.  This is poses a reputational risk to nixpkgs if exploited.

This feature's main use cases are precompiled binaries, which are leaf packages that need `patchelf`ing anyways.
