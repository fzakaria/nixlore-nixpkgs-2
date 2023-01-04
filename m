From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 04 Jan 2023 21:46:28 +0000
Message-ID: <207108.c1371465915@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#issuecomment-1371465915
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wow. First of all, thx @ners for working on nom integration, that’s pretty cool. Sorry for the large following brain dump:

### Context

Let’s think about the right thing to do here: As when I started nom, the “correct” solution in my opinion still would be, to simply improve the nix ux. This wrapper business is quite inelegant. E.g., I recently noticed that my patch for nix, which made it print the right information when doing `nix build -v` does not apply for `nix develop` which makes `nom develop` output less useful, than it’s supposed to be.  (And nom develop was a dirty hack from the beginning, duplicating eval, like your nix run wrapper in nix-monitored). We could slowly and with effort expand nom to cover all corner cases correctly, but it’s not pretty.

My rationale to do it anyway was that it was fun and I wanted to write Haskell instead of C++. I still believe that there is no theoretical reason that nix couldn’t have really nice and performing UX written in C++. To be honest I know from my benchmarks, that most of the work nom does is parsing and then reconstructing nix program state, sometimes needing to do weird stuff and bad heuristics, because nix output is not as informative as needed. The printing part is actually only a small part of the used up cpu time … 

Writing a C++ wrapper for using nom is a bit ironic in itself, and arguing with low overhead doesn’t strike me as a very strong argument. (Unless you have benchmarks.) But I started with the questionable language choices, so I shouldn’t do the judging here.

### Detailed critique

Anyway, let’s get into the details of what nix-monitored does.

1. It supplies symlinks for nix commands and provides a module.
2. It adds notifications to builds.
3. It simply wraps nom for commands which nom supports natively.
4. It adds special handling for nix run.
5. It defaults for best guess nom piping for anything else.

As sandro already mentioned nix is quite central to a nixos install and I am really keen on not bricking systems with nom. So I am a bit scared of 5. I would suggest to not do it, rather we should expand the list of supported commands on a case by case basis and defaulting to pass-through for the rest. There is also the problem, that even if the nom handling works well for the default use case of a command (like nom build), nix has a ton of command line options and some of them can and do change program behaviour in a way that our wrapping approach might cause problems.

Step 4. could easily be upstreamed to nom. 1. we could just do with nom.

I am not sure what to do about the notifications, though. Maybe we can upstream them into nom, too. My main argument against that is cross plattform compat and handling.

### What to do

So overall, I think there would be even less packaging and runtime overhead with just directly doing this with nom. I would be certainly open to merge those features. But I have to hand in a thesis in a few weeks, so I can’t implement them myself atm.

The other direction to go would be in my opinion to again drop the special command handling code from nom and move that into nix-monitored. Maintaining half of the handling in nom (nom build, nom develop) and half in nix-monitored (nix run, etc.) doesn’t appear very wise to me. The problem here is that using nom in wrapper mode has advantages and more flexibility for future development.

No matter what we do, I would very much prefer `nix-monitored` to use `--log-format internal-json` + `nom --json` which should give much more detailed output.

### Summary

I love most of what this PR does, including the fact that it has tests. Just not sure if this approach is the right way to go. I would probably favor upstreaming the necessary stuff into nom and to then write this module around nom.

Also, we need a story for the user to have an easy opt-out to the original nix command in case something goes wrong.

This is just my quick judgement after looking at this. I am open to changing my mind and talking through the details here or on matrix. (To be honest, I would have loved you to contact me earlier about this.)

To be clear: I love all the features that this PR provides and would enable them immediately, if available.
