From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 01 Feb 2021 14:42:15 +0000
Message-ID: <100655.c770906958@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770906958
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> --sysconfdir=/run/current-system/sw/etc

Sorry, I need some context here. Is this a path that there is likely to be general agreement on among NixOS developers, or is it a new invention by @LuigiPiucco that is unique to this particular attempt to solve this particular issue?

If this is a path that is likely to survive into an implementation that is in some sense official, then I can add it to libcapsule. However, I'm somewhat uncomfortable about hard-coding a NixOS-specific path that has no obvious connection with NixOS - I would have (perhaps naively) assumed that if NixOS is inventing a path for downstream-only use, then that path would mention `nix` somewhere?

If `/run/current-system/sw` is a non-obvious but commonly-used Nix idiom (like the way Debian uses `/usr/lib/${multiarch_tuple}`, Flatpak uses `/run/host` and Fink uses `/sw`), then I can add it to libcapsule already and that's one less thing to fork here, but if it's completely arbitrary and likely to change before this code is production-ready, then I'd rather not add it to the search path yet. Please help me to tell the difference?
