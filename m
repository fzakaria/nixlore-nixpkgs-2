From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Wed, 14 Apr 2021 17:57:01 +0000
Message-ID: <114828.c819719193@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-819719193
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos what's wrong with just pushing it, and then whenever bitrot happens wait for the opensource fairies to open a PR?

It's an option but the probability to get problematic regressions is much higher, people might disagree on which revisions to pick, when / how often to update, etc. That's why I'd prefer to stick to a clear plan (also e.g. our `gn` in Nixpkgs is based on `master` and IIRC it basically bitrots until something breaks and someone updates it) - it's not required but I fell like it'd work much better.

> is there a way to mark a package "non-essential", or "optional"? i.e. failing to build shouldn't cause any blockage. llvmPackages_git would be a good candidate. (that is, unless it would be used for building chromium)

It would be non-essential by default so it should be fine. It might even be best to add the attribute via `pkgs/top-level/aliases.nix` so that nothing in Nixpkgs will "accidentally" depend on it (which would make updates much easier but we need to check if Hydra still builds it then).
