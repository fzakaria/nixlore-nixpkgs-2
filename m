From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake.nix: inject Nixpkgs revision into `lib`
Date: Wed, 12 Jul 2023 22:16:27 +0000
Message-ID: <242732.c1633279318@nixpkgs.nixlore.dev>
In-Reply-To: <242732@nixpkgs.nixlore.dev>
References: <242732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242732#issuecomment-1633279318
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought of one slight complication here: you can still end up with `pkgs.lib` and `lib` desynchronized in a NixOS configuration. But "use `lib.trivial.version` rather than `pkgs.lib.trivial.version`" seems like an easier rule of thumb than the current hacks people need to do, and there's other ways those two can drift anyway. It could be solved by injecting an overlay to patch `lib` into the NixOS `nixpkgs` options, or outright having that as a default, I guess.
