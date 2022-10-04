From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: ensure all derivations provide python modules
Date: Tue, 04 Oct 2022 08:33:33 +0000
Message-ID: <194205.c1266590954@nixpkgs.nixlore.dev>
In-Reply-To: <194205@nixpkgs.nixlore.dev>
References: <194205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194205#issuecomment-1266590954
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an eval penalty to this? and if so how high would it be?

Additional eval load is negligible for this.

> We really need types in Nixpkgs so we can check them and filter based on them.

Other solutions:
1. whitelist
2. mark setup hooks as such and allow hooks

Some packages to consider as well:
- `python` (the interpreter), I think we could use `toPythonModule` on it.
- `recursivePthLoader`. Should get rid of this.
