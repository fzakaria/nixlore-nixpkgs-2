From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Mon, 18 Oct 2021 18:53:12 +0000
Message-ID: <142015.c946066646@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-946066646
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're talking here about a *breaking* change.

The only way to make sure it's not breaking is to continue supporting *only* the old-school FB_SIMPLE as built-in, meaning it would require actively going against the direction mainline is going into. Note that this is not an ARM problem. `efifb`, `[u]vesafb` and similar "simple" framebuffer implementations are already going in this direction in 5.15, which is now at rc6.

To *correctly* handle the change we pretty much need a rewrite of the modules handling in stage-1. This is because we'll need to handle more complex cases. E.g. only add the specified modules for a given kernel revision, and provide the appropriate semantics so end-users can disable the modules without losing all default modules.

Though, @flokli, I'm not confident the logic here stands. There is a lot of built-in drivers that should be made modules according to this logic. If we follow the **current** logic used in Nixpkgs/NixOS, we would add `SIMPLEDRM` and the minimum required dependencies as built-in. Considering this is what's going to be used to replace `FB_EFI` and `FB_VESA`. I'm not saying this is what *should* be done. Only observing the current state. Re-considering the whole kernel configuration is a separate exercise, one that we probably *also* need.
