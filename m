From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml_4_00_1, ocaml_4_03: mark as insecure
Date: Tue, 19 Apr 2022 11:07:24 +0000
Message-ID: <120772.c1102511832@nixpkgs.nixlore.dev>
In-Reply-To: <120772@nixpkgs.nixlore.dev>
References: <120772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120772#issuecomment-1102511832
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem I see is that these CVEs also affect other OCaml versions that are still used for other stuff. Today I feel that `knownVulnerabilities` should be applied consistently and I don't want to add it to stuff that's user-exposed without an OK from @vbgl (the problem with compiler CVEs is that it's dubious whether X is *actually* affected).

I think there's an CVE in some shape or form for everything <4.06. At one point I tried to get rid of all uses of those in nixpkgs, but due to a lot of un-/half-maintained stuff we still package this is not really feasible.
