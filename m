From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: make update.sh more robust
Date: Thu, 15 Jun 2023 12:19:10 +0000
Message-ID: <237909.c1592936944@nixpkgs.nixlore.dev>
In-Reply-To: <237909@nixpkgs.nixlore.dev>
References: <237909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237909#issuecomment-1592936944
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada and like @adisbladis mentioned somewhere, I also had a different hash values than the accepted PR for Lemmy 0.17.4 that is now merged in master, meaning manual upgrade process does not produce the same hashes than update script. I can debug this further in 2-3h

Edit: it might be due to the fact that you are not fetching submodules in update.sh but in nix packages you are. Try with `--fetch-submodules` for `nix-prefetch-github` command (not sure what is the default there).
