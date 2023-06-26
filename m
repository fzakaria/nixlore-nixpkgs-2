From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Mon, 26 Jun 2023 07:33:18 +0000
Message-ID: <234311.c1606875691@nixpkgs.nixlore.dev>
In-Reply-To: <234311@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#issuecomment-1606875691
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @phip1611 what you are trying to do — using nix-shell to build a rust-enabled kernel outside of nixpkgs — is a valid use case, however I would consider it a different issue than providing a rust-enabled kernel in nixpkgs, and as such out of scope of this PR.


Hey @yu-re-ka ,
I think there was a misunderstanding. I just used the nix shell to get the right toolchain to check what needs to be done inside the kernel build derivation. My key point was: to ensure that we get everything right in this PR, `scripts/target.json` must be generated when `CONFIG_RUST=Y` so that out-of-tree modules can be built.
