From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: make big-parallel
Date: Tue, 24 Aug 2021 08:58:06 +0000
Message-ID: <135483.c904457339@nixpkgs.nixlore.dev>
In-Reply-To: <135483@nixpkgs.nixlore.dev>
References: <135483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135483#issuecomment-904457339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--cores 8` gave about 5% longer time, and `--cores 4` additional 26%.  Hydra is now set up that without the big-parallel tag it uses `--cores 2` (in some cases), so I'd expect this PR to cause some speed up typically, even though the build doesn't scale well above `--cores 4`.
