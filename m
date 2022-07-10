From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Sun, 10 Jul 2022 07:47:02 +0000
Message-ID: <177012.r1033602667@nixpkgs.nixlore.dev>
In-Reply-To: <177012@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012#pullrequestreview-1033602667
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm trying to get us out of the business of passing system doubles around inside Nixpkgs, because not all platforms Nixpkgs supports can be expressed with a double.  It looks like this change only affects the entry point to NixOS, and will actually make it easier for a flake user to set e.g. `localSystem.config = "x86_64-unknown-linux-musl";` (this would also be important for all of the various ARM ABI variants), so this seems to be a step in the right direction.

Deprecating the `system` argument to eval-config.nix is definitely a good step, and something I was planning on proposing soon myself!

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
