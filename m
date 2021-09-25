From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] hedgedoc: 1.8.2 -> 1.9.0, fixes CVE-2021-39175
Date: Sat, 25 Sep 2021 22:46:37 +0000
Message-ID: <139238.c927193979@nixpkgs.nixlore.dev>
In-Reply-To: <139238@nixpkgs.nixlore.dev>
References: <139238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139238#issuecomment-927193979
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, found the problem (and with this explanation, `master` is also affected, so I'll fix that first):

* the first part is rather trivial: `yarn2nix` runs `nix-prefetch-git` without `--fetch-submodules`, but `fetchgit` fetches submodule sby default (I think that this behavior is really problematic btw). The easiest fix is to change the `nix-prefetch-git` of `yarn2nix`. COnsidering that noone else had this before, this just wasn't noticed until now.
* It took me a while until I realized that I still had some output path with the wrong hash lying around which silenced the error. HOWEVER, `nix-build --check` didn't raise an error even though it should which seems like a Nix bug to me (in fact, I would've noticed way earlier otherwise), will file a patch for that later.
