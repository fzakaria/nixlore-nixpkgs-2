From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Tue, 10 Sep 2024 02:04:10 +0000
Message-ID: <169475.c2339465378@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-2339465378
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change made evaluating cross packages very memory expensive, likely because there is no memoization on the override. I'm inclined to go for a revert, but I have no good idea about how to make the interpreter overridable any other way.

In the meantime, if you want to run out of memory, try `nix-instantiate ./. -A pkgsCross.aarch64-multiplatform.home-assistant`.
