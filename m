From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 24 Oct 2023 02:43:28 +0000
Message-ID: <252057.c1776411391@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1776411391
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was originally all hashed out on IRC about two months ago, and I failed to summarize it in a more stable medium.  Below is my attempt to do so, since we're coming back to some of the same questions which were already addressed.

> To merge things into master, CI should use the latest checks for master.

To clarify: "the latest checks" here refers to the *binaries (mainly the `rnix` parser, which needs `rustc`) needed by the tests.*  Any tests written in `nix` code (like `lib/tests`) will of course continue to be taken from the commit to be merged.

The question is, where do we get these binaries from?  Here are the options:

1. Build them at HEAD (i.e. at the commit being merged)
2. Build them at some commit pinned in nixpkgs which is updated automatically...
   a. with each merge of staging into master
   b. every time channels.nixos.org advances (i.e. hydra completes a build)
3. Build them at whatever commit happens to be reported by some nondeterministic website, such as channels.nixos.org, when CI queries it

> To merge things into _master_, CI should use the latest checks for master.

... by which I think you mean option (1) above:

> To merge things into _master_, CI should use **`rnix` built by `rustc` from** master.

This is the ideal strategy if you have unlimited compute power.

When we discussed it a month or two ago, the main objection was that it would mean that OfBorg would need to build `rustc` in order to run CI, and people said that would make CI slow.  I pointed out that for PRs against staging, OfBorg already re-bootstraps stdenv and cppnix for every PR, so we're sort of already paying that cost.  So I think (1) is okay, but others weren't sure.

I proposed (2a) as a compromise.  We're already well into the territory where anything that affects `rustc` has to go to `staging` anyways.

This was said to be too laggy (staging merges every ~two weeks-ish), so (2b) was proposed to give us fresher tooling.  I'm fine with that too.

> But still, you can still reasonably reproduce the CI result by looking at the CI logs, which will show you exactly what happened. It just won't be reproducible entirely in Nix.

This sounds more like (3) above, which I really have a problem with.  Please don't do this.  Determinism is precious.  It's always tempting to say "oh, we can allow just this little bit of nondeterminism, it's too hard or too much work to be totally deterministic" but this stuff accumulates like a form of debt.

Please.  It's really important that all the data needed to run CI are contained (perhaps by SRI-hash reference) within the nixpkgs repo and the commit being merged to it.  Any additional data source you have to pull in to run CI makes running it more frustrating and less reliable.
