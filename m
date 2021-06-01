From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: build without jit by default
Date: Tue, 01 Jun 2021 17:12:58 +0000
Message-ID: <119506.c852296672@nixpkgs.nixlore.dev>
In-Reply-To: <119506@nixpkgs.nixlore.dev>
References: <119506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119506#issuecomment-852296672
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In hindsight it's obvious that disabling JIT might lead to performance issues. What would the best course of action be here?

@dasJ could override this package with `jitSupport = true`, but then of course there will not be any binary substitution.

At least it's good to open an issue about this to have a discussion, since (I assume) just reverting this will bloat the closure size back up again. I'm not sure if there's a good solution different from re-enabling it by default though, since just overriding it for gitlab will inevitably lead to other packages with performance issues as well.

Maybe having it opt-out instead of opt-in was the best solution. It's also possible to provide a `rubyWithJit` package, which can then be used for any performance-sensitive package. That at least ensures there's binary substitution for ruby itself. The gems (presumably) will not take a long time to build (but don't quote me on that, I'm not really working on anything ruby), since I guess most of them don't need any (major) compilation steps. At least, that's typical for a lot of python packages.

Let's have this discussion in a issue though so we can get some different views.
