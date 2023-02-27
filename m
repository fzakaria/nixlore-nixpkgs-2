From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: fix build
Date: Mon, 27 Feb 2023 02:44:49 +0000
Message-ID: <218537.c1445600982@nixpkgs.nixlore.dev>
In-Reply-To: <218537@nixpkgs.nixlore.dev>
References: <218537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218537#issuecomment-1445600982
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unintended consequence

With our surface area, every bug is potentially a feature.

-------

Each version of `llvm` uses a hack to first select the `out` output, and then pretend that no output was selected. It was introduced for some compatibility reason.

https://github.com/NixOS/nixpkgs/blob/5d447a9e7009a116ab1e62dd5599b9272206067f/pkgs/development/compilers/llvm/9/default.nix#L66-L68

The comment had to be reinterpreted once. A better comment would be:

`llvm` historically had the binaries.  When choosing an output explicitly, we need to disable `outputSpecified` to get the expected behavior e.g. of lib.get* 

Previously, `overrideAttrs` also had the effect of removing and therefore disabling the `outputSpecified` attribute, regardless of previous output selection operations. This implicit resetting behavior has been removed in  5b2f597b116d56104d45c35587920323ed2a5666 as you point out.

The workaround in the llvm expressions was made in
 - https://github.com/NixOS/nixpkgs/pull/122554

This PR introduces many other fixes, but the specific workaround may have been made by mistake, as it does not seem to have caused a significant change in evaluation behavior, when simplifying to just `tools.libllvm;` and just `tools.libclang;` a couple of lines down, neither `ruby` nor `gnucash` change (attributes taken from the discussion and ofborg diff resp.).

Removing the workaround does fix the behavior for root. It seems like a better fix, as it removes two workarounds instead of adding one. I'll make a PR so we can assess the impact with another ofborg diff.
