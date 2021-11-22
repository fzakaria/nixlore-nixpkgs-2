From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't merge hierarchical options into submodule (or freeform option)
Date: Mon, 22 Nov 2021 16:05:13 +0000
Message-ID: <146882.c975676734@nixpkgs.nixlore.dev>
In-Reply-To: <146882@nixpkgs.nixlore.dev>
References: <146882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146882#issuecomment-975676734
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could then of course also be used to declare the option in the first place.

I would prefer for `options.foo."*".x` to just create `x` in the submodule instance where `name` is `"*"`. Besides being more predictable, it doesn't lock people into thinking about submodules the way many already do; merely as a way to create a data structure. Modules are suitable for organizing logic as well. For instance, the systemd modules are quite messy. At least some of its logic has a natural place in the module tree and refactoring it that way could clean up the mess of utils libraries.

> if we implement this, we should also implement the same functionality for submodules nested in attrsOf's

We could. We'll be removing restrictions and it's ok to do one at a time. We should certainly consider it though.
