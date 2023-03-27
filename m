From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: hide darwin jobs in hydra-report.hs
Date: Mon, 27 Mar 2023 11:16:13 +0000
Message-ID: <223042.c1484962348@nixpkgs.nixlore.dev>
In-Reply-To: <223042@nixpkgs.nixlore.dev>
References: <223042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223042#issuecomment-1484962348
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That does seem odd. Why is that? (or was that?)

It's a implementation detail leaking, really. Aggregate jobs are derivations, so they must have a `system` which they inherit from the Hydra evaluator. I guess we'd need to special case them in `hydra-report.hs` and hide the platform just like the jobset (sort of) does.
