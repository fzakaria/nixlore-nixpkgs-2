From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Fri, 01 Jan 2021 15:43:56 +0000
Message-ID: <108010.c753331158@nixpkgs.nixlore.dev>
In-Reply-To: <108010@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#issuecomment-753331158
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout
You are right, `0.3` does not build.

Please help to understand what is the best algorithm to do here:

I arrived because we made a `hnix-store-core` and `hnix-store-remote` both `0.4` releases to Hackage.

My friends released a broken `0.3` previously, so I went in the project and made sure to make things work further after, deployed CI both Cabal builds and Nix builds, and did stuff to made sure that the next releases would be assured to work.

Right after every Haskell project release I involved in - I do what is proper - I open Nixpkgs and check the descriptions of those projects we just released to Hackage, in Nixpkgs.
Knowing that Stackage almost fully automatically updates every midnight UTC. And that everything else gets managed by you and the team through the week, and that Peti merges it all on Friday, after he made his updates and work.

So what is a proper way to do it.

Then guys released the `0.4` on Hackage. The situation we have with `*-remote` is more complex then the classical case, because it is custom Nix-fueled monorepo, guys priorly made a number broken releases of dependent packages they so far not fixed, and on top of it guys on releases hit the Hackage Build Matrix bug. But our CI and scheduled builds show that releases are Ok.
https://github.com/haskell-nix/hnix-store/runs/1632365896?check_suite_focus=true
https://github.com/haskell-nix/hnix-store/runs/1632473259?check_suite_focus=true - this one tracks the Nixpkgs channel.
And we already use working `0.4` release, I migrated project downstream to it.

But all that complexity on top - does not touches the main core question and procedure:

* Right after we made releases - I went and cleaned up things in the Nixpkgs `haskell-updates` branch, so on Friday after Hackage regeneration and the merges the `hnix-store-remote 0.4` would work.

What do you recommend. I like doing it proactively and so people also can do it proactively right after releases, and I even went some way to check it directly during development: https://github.com/marketplace/actions/automatic-haskell-project-integration-test-to-nixpkgs. And I use it in normal Haskell repos, but `*-store-*` is a monorepo, and so far I need to adjust the action code to support Nix monorepos.

But overall. If person arrives with patches right after the release - we have *this problem. And doing/shipping it a 1.5 week later seems like an additional hustle to keep in mind and shedule, and with that it creates that timeframe in-between Hackage release and the Nixpkgs merge when the normal Hackage release may be still marked broken etc in Nixpkgs for a weak or so.

So far, what I made is this action - that moves the Nixpkgs store integration check before the project release, so in the upstream we always have a pulse of clean integration of Hackage release into Nixpkgs.

What we can do to ease the process we have with Hackage&`haskell-updates` misalignment.
Maybe some way to run a test that takes the Nixpkgs `master`, autoregenerates Hackage DB, and tries the patch on it.
I would think about these processes and interested in what thoughts you provide.
