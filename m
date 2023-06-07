From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Wed, 07 Jun 2023 16:47:20 +0000
Message-ID: <236407.c1581188212@nixpkgs.nixlore.dev>
In-Reply-To: <236407@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#issuecomment-1581188212
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may need to look at the history of [`importCargoLock`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/import-cargo-lock.nix), for it looks like a custom implementation. I'm guessing it was done this way because otherwise there is no way to derive a hash automatically like `fetchCargoTarball` requires.

Beyond seeding `init.evcxr` using a convenient syntax, is it also your goal to build this so that `evcxr` uses nix to bundle its crate dependencies and avoids calls to the network?
