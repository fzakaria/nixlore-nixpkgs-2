From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Tue, 23 Jun 2020 20:38:13 +0000
Message-ID: <91347.r436125643@nixpkgs.nixlore.dev>
In-Reply-To: <91347@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#pullrequestreview-436125643
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE I don't really consider workflows using the system compiler as supported, this breaks as soon as you also need to link against a library. I would highly recommend you look in to a workflow with nix-shell (and perhaps direnv) instead.

That said, this makes the compiler configurable by the build environment and also removes gcc from the closure, which isn't needed for standard go. So this is a nice improvement.
