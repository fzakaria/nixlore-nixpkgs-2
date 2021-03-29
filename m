From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 29 Mar 2021 20:03:26 +0000
Message-ID: <112928.c809673951@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-809673951
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann just to see if I got things right.
foot is a terminal emulator and the stimulusGenerator is generating seeded random data as input to the emulator, and injects the profiling of the terminal back to the PGO build. Is that correct?

The way gcc does PGO is by compiling gcc itself and gathering profiling information from that build. I don't even know why there is entropy here.
Is that the non-deterministic build ordering (build is run in parallel, so different gcc calls are run out of order according to scheduling)? Is there any other factor?
Filesystem ordering? (gosh I fear the disorderfs now!)
