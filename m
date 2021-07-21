From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Wed, 21 Jul 2021 21:49:21 +0000
Message-ID: <103560.c884522209@nixpkgs.nixlore.dev>
In-Reply-To: <103560@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#issuecomment-884522209
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to be late to the party.

I've rebased this and taken it for a spin: https://github.com/bendlas/nixpkgs/tree/clojupyter

First thing I noticed was that the build seemed to access my user's `.m2` repository, but that was a red herring, and actually a duplicate of https://github.com/NixOS/nix/issues/3693. Thanks @dasJ for pointing me to this.

So after applying the `LD_PRELOAD` hack to disable nscd, I got the build to run, but had to update the fixed-output hash.

I then changed the build to unpack the standalone jar into the target directory. The jvm is just as happy to run bytecode from a directory of `.class` files, as it is running from a jar. I suspect that this resolves the repro issue (please verify by rebuilding my branch), because the `.jar` format isn't exactly geared towards reproducability. IIRC, `.nar` files are carefully geared for that use case.

In addition to verifying this fix, I'd also like to discuss the options for getting rid of fixed output:

dwn: thanks for bringing it up. the way i conceptualized it, it's very much intended to solve packaging like this. unfortunately, it has gotten too unfocused to be useful, and it's not very modular. I'm addressing these issues by building it up straight on `lib/modules.nix`. First attempts look promising, but it may take any amount of time before I can recommend either the current or reworked approach. OTOH, some of it's functionality around resolving dependencies into class paths won't need to change very much any more. The reason I haven't pushed for upstreaming them was, that there is already mvn2nix, and before proposing to reconcile with or replace it, I'd like dwn's story to be fully straight. But if people are interested in this, I'd be happy to collaborate.

mvn2nix: do you have a link to the issue, you mentioned, @thomasjm? as far as I'm aware, it should work fine together with https://github.com/talios/clojure-maven-plugin and its main problem is just the sheer bloat of its generated files (due to internal duplication)

clj2nix: cool, I hadn't seen that. In theory, it should be pretty easy to just convert (a subset of) a `project.clj` to a `deps.edn`, but why bother? You could just run it on a custom `deps.edn`, that has a dependency on https://clojars.org/clojupyter
