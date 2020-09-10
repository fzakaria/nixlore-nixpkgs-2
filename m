From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Thu, 10 Sep 2020 18:28:59 +0000
Message-ID: <97023.c690603457@nixpkgs.nixlore.dev>
In-Reply-To: <97023@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-690603457
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we could add syntax sugar to make it top-level like `config`, `freeformType` etc? I don't think we should recommend defining stuff in `_module`. This will be everywhere.

It'd be great to have a way to turn all warnings into errors too.

I'll have to take a closer look at `triggerPath`, but do you think it's still going to be possible to collect all assertions and warnings without relying on `trace` and `throw`? I suppose even if we can, some configurations may turn out to accidentally(?) rely on laziness to avoid some checks.

Which reminds me - `checks`, perhaps that's usable as a generalization of assertions and warnings? For that matter, even derivations can serve as checks. So you'd have `{config, ...}: { checks.portConflict.type = "assertion"; checks.checkConfigSyntax.check = pkgs.runCommandNoCC .....; }`. It does collide somewhat with flake `checks` though, terminology-wise. Not sure if too out-of-the-box, but it does affect the naming scheme, so it's worth considering.
