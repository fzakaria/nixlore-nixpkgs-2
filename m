From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] umap-learn: fix build
Date: Mon, 29 Nov 2021 09:04:08 +0000
Message-ID: <147770.c981420344@nixpkgs.nixlore.dev>
In-Reply-To: <147770@nixpkgs.nixlore.dev>
References: <147770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147770#issuecomment-981420344
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was broken in update to tensorflow 2.7.0, which is not in 21.11. I assume, that previously tensorflow would ship a copy of keras, and just "depends" on it. In nixpkgs, currently, we don't have `keras` in `tensorflow.propagatedBuildInputs`, so it needs to be added explicitly as needed.
