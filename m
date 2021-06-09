From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Wed, 09 Jun 2021 20:18:13 +0000
Message-ID: <121259.c858072692@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-858072692
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the cargo-vendor package affects the FOD's hashes in buildRustPackage, then why doesn't buildRustPackage just use it's own static cargo-vendor package which is never to be updated.

format changes do happen https://github.com/rust-lang/cargo/pull/7579/

> Other language frameworks dump massive package indices into nixpkgs which seems to be accepted as well.

they are a massive pain as well: constant merge conflicts, and no one dares reviewing/accepting PRs regenerating nodpackages for example.
So it's a tradeoff, with no perfect solution.
