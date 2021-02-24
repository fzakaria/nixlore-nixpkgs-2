From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld displays nothing in right pane when comparing directories
Date: Wed, 24 Feb 2021 17:58:28 +0000
Message-ID: <106844.c785262635@nixpkgs.nixlore.dev>
In-Reply-To: <106844@nixpkgs.nixlore.dev>
References: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-785262635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rdw20170120 Installing libraries like that will not help you with Nix. You would need to edit the meld expression to disable `strictDeps`.

> It has been my understanding that Nix derivations are exhaustive, so dependencies cannot be missed like this.

That is true for dependencies the project’s build system checks at build time (e.g. linking of C libraries and other similarly static environments). More dynamic ecosystems like gobject-introspection or gdk-pixbuf will only fail at runtime when a dependency is missing.

> However, it seems to me now that it depends heavily on how thorough was the writer of the derivation. Apparently it is still possible to pick up undeclared dependencies that make installation appear to work.

Right, dynamic dependencies are influenced by environment variables so they require wrappers, which can be forgotten or not noticed due to contaminated environment (e.g. when running the project in a terminal emulator that itself is wrapped). Or strict hermeticity would not be practical. And then there is the `strictDeps` bug that makes the wrappers inefficient.



>  I assume a strict sandbox is then the answer, which not everyone will take the trouble to invoke properly.

Missing sandboxing is not the issue (our CI is sandboxed, probably even on Mac but I am not familiar with the platform) as all dependencies checked at build time are there. The run time is the problem – compare static and dynamic programming languages.
