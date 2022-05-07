From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: 4.0, 4.2, 4.4 and 5.0 broken at master
Date: Sat, 07 May 2022 13:06:19 +0000
Message-ID: <171928.c1120206629@nixpkgs.nixlore.dev>
In-Reply-To: <171928@nixpkgs.nixlore.dev>
References: <171928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171928#issuecomment-1120206629
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok. So it should be possible to bisect this. I can try to look into this later. But you are happy to take a stab at finding out wich commit introduced the regression.

My bisect attempt pointed first failure to: https://github.com/NixOS/nixpkgs/commit/999a16ca632ae8ea042b29869af540abc3372500 (PR #168737)

Previous commit (f3803e3d17d067e565ac1f9ee6512f908aefd353) builds fine.

But. I had to cheat. Because [`1be4226669a58a64db6118c5d257ceaee02589cd`](https://github.com/NixOS/nixpkgs/commit/1be4226669a58a64db6118c5d257ceaee02589cd) was first top-level commit for package `mongodb-5_0`. (And it builds fine.) No commit before that would find `mongodb-5_0` package. So I informed every commit that `nix build` failed to find package as good.
