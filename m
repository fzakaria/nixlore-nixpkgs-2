From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Fri, 13 Nov 2020 00:30:36 +0000
Message-ID: <103501.c726426712@nixpkgs.nixlore.dev>
In-Reply-To: <103501@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#issuecomment-726426712
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, `XDG_DATA_DIRS` now follows strictDeps-like behavior. No mixing with cross-compilation outputs will occur.
(If some hypothetical build saves `XDG_DATA_DIRS`, that's equivalent to saving the builder's `PATH`; just one out of a thousand potential bad build ideas)

Also `XDG_DATA_DIRS` is now always exported as one will expect it to. Previous behavior was potentially confusing.
