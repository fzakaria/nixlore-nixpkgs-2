From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sat, 28 Nov 2020 00:22:46 +0000
Message-ID: <100655.c735016912@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-735016912
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest beta version of SteamLinuxRuntime_soldier, we automatically do the equivalent of `--filesystem=/nix`, so you shouldn't need to do that any more.

> Starting a container with a copy of the host system instead of a runtime is meant to still work, but Steam never does that and we don't regularly test it, so it isn't surprising if there have been regressions.

This will only matter to people like @moben who are setting up unusual situations for debugging, but there was indeed a bug here, which we fixed recently. I think it's fixed in the current beta (if not, it'll be in the next).
