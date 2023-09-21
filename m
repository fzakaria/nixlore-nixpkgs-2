From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert the sudo-rs change: #256294, #253876
Date: Thu, 21 Sep 2023 11:13:01 +0000
Message-ID: <256472.c1729358164@nixpkgs.nixlore.dev>
In-Reply-To: <256472@nixpkgs.nixlore.dev>
References: <256472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256472#issuecomment-1729358164
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honest question: do we have any precedent in NixOS right now for `.package` options used to swap between two separate implementations of a given binary/set of binaries? The closest that comes to mind is MySQL/MariaDB, and those are forks with a close lineage, not independent reimplementations.

I'll quote `sudo-rs`'s own documentation: "sudo-rs supports less functionality than sudo. Some of this is by design." or "Some parts of the original sudo are explicitly not in scope.", or "work may evolve beyond that target. We are also looking into alternative ways to configure sudo without the sudoers config file syntax". Rephrasing: `sudo-rs` is not attempting to be a full drop-in replacement for `sudo`, only one that works in basic/common use cases. This is further proven by several instances of `config.security.sudo.package.pname != "sudo-rs"` in this PR and the fact that the current `sudo` NixOS test suite does not pass without alteration for `sudo-rs`, which IMO are a very strong smell.

FWIW, a grep for `package.pname` in `nixos/` confirms what I thought: this is basically an unprecedented pattern, with the exception of two assertions for `searx` vs. `searxng` (which are direct forks of each other), and one assertion for `nginxQuic`. Nothing that does conditional configuration logic based on `pname` really currently exists other than what was implemented in this PR.

(Note that I'm unlikely to go into any deep technical debate here, since TBH my first round of review on the original PR was basically dismissed by the author, and it has now been proven that I actually reported a valid bug… no energy for this.)
