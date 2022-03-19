From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: improve how the commandline flags are generated
Date: Sat, 19 Mar 2022 12:31:13 +0000
Message-ID: <164846.c1073001848@nixpkgs.nixlore.dev>
In-Reply-To: <164846@nixpkgs.nixlore.dev>
References: <164846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164846#issuecomment-1073001848
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since the args end up in a systemd Exec directive and contain user-specified strings we'd suggest dropping the concatenation and running the list through [`utils.escapeSystemdExecArgs`](https://github.com/NixOS/nixpkgs/blob/cb79bef94ebe76ef1d97db6f98fa4b998c7758f2/nixos/lib/utils.nix#L66) where it's used in the unit instead. ~~not sure whether that can break existing configs that rely on systemd interpolations though. :slightly_frowning_face:~~(those likely don't exist because this was done in shell not long ago)
