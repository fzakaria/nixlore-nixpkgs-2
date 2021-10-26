From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Tue, 26 Oct 2021 21:25:27 +0000
Message-ID: <141684.c952339263@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-952339263
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 A wild guess:

Your issue could be UB or a race condition etc. which is deterministic but affected by the binary layout and influenced by -frandom-seed, which is based on the outPath. So changing e.g. the version changes the outPath, shuffling up the bits and coincidentally "fixing" the result (and in a reproducible way).
