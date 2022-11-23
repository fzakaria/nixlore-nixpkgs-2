From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-airflow: 2.4.1 -> 2.4.3
Date: Wed, 23 Nov 2022 23:41:22 +0000
Message-ID: <202208.c1325774158@nixpkgs.nixlore.dev>
In-Reply-To: <202208@nixpkgs.nixlore.dev>
References: <202208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202208#issuecomment-1325774158
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible upstream switched the revision pointed to by the 2.4.3 tag and the machines we have it "working" on just have cached versions of the source?

That was my suspicion too, but the git checkout in the source derivation that matches my original sha256 has the same git sha as the one fetched by nix-prefetch-git. I've also tried building on a new machine and didn't get an error.

I'm starting to wonder if the fact that the main derivation and the frontend derivation share a source derivation, and the frontend one does a `postPatch` could lead to problems.
