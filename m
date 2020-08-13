From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Thu, 13 Aug 2020 17:12:59 +0000
Message-ID: <95331.c673600144@nixpkgs.nixlore.dev>
In-Reply-To: <95331@nixpkgs.nixlore.dev>
References: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331#issuecomment-673600144
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another approach that may be more suitable for you is the one in e.g. `cargo-make`:

That's more or less just another (better) variant of my first sample (replacing `mkDerivation` with `runCommand`). It e.g. still produces tree store paths (the 3rd one combining the files from the other two - though with `nix.autoOptimiseStore` this will at least get deduplicated).

I also just realized that my title for this issue might be a bit misleading. It's mainly about adding an abstraction to make this easier as well as more efficient. See e.g. https://github.com/NixOS/nixpkgs/pull/91050#discussion_r442371134. And IMO we should certainly try to avoid adding entire `Cargo.lock` files to Nixpkgs as that creates huge diffs (and limits scalability of our monorepo - IIRC this is(/was?) also the biggest blocker for building npm/yarn packages from source in Nixpkgs).
