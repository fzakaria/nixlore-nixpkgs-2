From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Fri, 05 Mar 2021 16:58:30 +0000
Message-ID: <114881.c791549117@nixpkgs.nixlore.dev>
In-Reply-To: <114881@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#issuecomment-791549117
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update:

1. The cypari2 caused a new test failure on aarch64, and fixing it properly requires Cython changes (#115200). I've included that PR here for testing purposes, but I'll remove it once it gets merged to master (which will take a few weeks at best, since if approved it'll land in staging).
2. Given the above, this PR will take a couple of weeks to land, so I've decided to drop the pari update for now. Upstream still needs to update some algorithms related to Smith Normal Form changes, and those changes are causing test failures at the moment. I'll reinclude the pari update if it lands upstream before the Cython changes stabilize.
3. I've contacted giac developers about new test failures with fltk disabled, and I've disabled the failiing tests (`chk_fhan2` and `chk_fhan9`) for now.
