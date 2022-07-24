From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM needs additional maintainers (mainly for updates)
Date: Sun, 24 Jul 2022 14:15:26 +0000
Message-ID: <171047.c1193327128@nixpkgs.nixlore.dev>
In-Reply-To: <171047@nixpkgs.nixlore.dev>
References: <171047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171047#issuecomment-1193327128
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the git conflict resolution seems like it may require deeper knowledge than I currently have. Could you put some steps down that I could try to follow to see if I have the expertise to do it?

It's not really difficult but requires (advanced?) VCS/Git knowledge. Unfortunately it'll probably take quite a bit of text to explain and I don't have a good link :o The way I do it (using Git) is basically: Checkout the old LLVM revision, import the Nixpkgs patches, rebase against the new LLVM revision (that way Git will perform the 3-way-merge for me and I just have to resolve the conflicts (and I use `merge.conflictStyle = "diff3"` in my `~/.gitconfig` (s. `man git-config`) so that I always have all of the context to resolve the conflits). And if you keep up with Nixpkgs changes (i.e. keep the imported LLVM patches in sync) you only have to rebase next time. Anyway, that's just how I do it - there could be good or even better alternatives.

> The GNU install dirs patches are difficult, I agree. The git stuff isn't so bad (although this last instance was rough) I think they're the biggest pain point re:getting things building (vetting/testing aside for now).

Yeah, it's just tedious work that takes time and I don't have the motivation for it anymore (it's important but I lack time for it and only need LLVM for Chromium).

> Can we push on this?

AFAIK it's progressing slowly but I stopped following the progress (IIRC quite a few patches have been merged though). Anyway, it's progressing but not nearly as fast as I was hoping when they were added to Nixpkgs...

> Or are there other options/approaches we can take? If that's not in the cards, how about we work on documenting what they do and why they're needed (or what to check to ensure things are as-expected) so that it's easier to port them with confidence?

@Ericson2314 could you give us a brief update on the current status/progress/plan of those GNU install dir patches?
re:Documentation: Most of the relevant information if probably linked here + in the commit message(s): https://github.com/NixOS/nixpkgs/pull/111487 (although we'd need something up-to-date... regarding the progress, [Phabricator](https://reviews.llvm.org/) links, etc.).

> If there's an LLVM team I'd like to be part of it.

Cool :) I think it'd be good/important to create such a team.

> +1 for documentation.

Also +1 for that. IIRC we currently have basically no LLVM documentation at all :o

> I'm currently trying to build llvm_15 for work (the new js-backend for GHC requires it) and running into a lot of patch issues which I do not understand where they come from, why they are needed or how to proceed. Honestly any documentation would be incredibly helpful. The same issues happen with llvm_latest after updating with either script as well.

Yeah, packaging newer LLVM releases or updating `llvm_latest` is basically a PITA atm (time consuming).
Another PITA is that PRs often don't update `pkgs/development/compilers/llvm/git/` as well (which would be the most important thing to target...). Ideally, packaging a new LLVM release should require few changes other than `cp -R pkgs/development/compilers/llvm/git pkgs/development/compilers/llvm/$n` but in reality it requires digging through the Git history and applying missing patches first...
