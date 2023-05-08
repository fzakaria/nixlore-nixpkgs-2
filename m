From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fishPlugins.foreign-env is missing a dependency
Date: Mon, 08 May 2023 15:28:23 +0000
Message-ID: <230580.c1538574615@nixpkgs.nixlore.dev>
In-Reply-To: <230580@nixpkgs.nixlore.dev>
References: <230580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230580#issuecomment-1538574615
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cole's correct--I'd expect osh to throw parse errors on fish scripts.

That said, this specific plugin is a good example of how tricky the long tail gets. The actual use of env in the plugin is embedded inside a string argument to a bash invocation, so attacking it isn't as simple as just bolting on a fish parser--it also entails knowing what you'll find inside bash's `-c "..."` argument, encoding that knowledge in the resolver, being able to recognize the argument in the source/AST, and the ability to use a bash parser to handle the invocation.

FWIW:
- In the mid-term I'm trying to help Oil with some refactoring to pave the way for its C++ implementation to serialize an AST, at which point I hope to be able to abstract resholve up a level and think about adding parsers for things like zsh, fish, Makefile, etc. I'm a little ambivalent about that, though--one advantage of puppeteering a high-quality parser that powers a working shell is that resholve can selectively evaluate bits of shell in order to handle some things that aren't technically decidable from a purely static parse.

- I'm also interested in whittling down the broader problem (i.e., resolving all shell languages, identifying programs in other languages that shell out or exec), but hands and time are always short. `binlore` is an early draft of a low-resolution YARA-based search that uses outputs to guess at whether there's exec behavior present. There's probably a good bit of room to improve it with better rules, and I suspect we could improve accuracy a lot (with binlore or some other tooling) if we were running against source.
