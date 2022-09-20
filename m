From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 9.6 -> 9.7
Date: Tue, 20 Sep 2022 13:37:54 +0000
Message-ID: <189891.c1252368358@nixpkgs.nixlore.dev>
In-Reply-To: <189891@nixpkgs.nixlore.dev>
References: <189891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189891#issuecomment-1252368358
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c It's more annoying than that, even. A bunch of tests which communicate with GAP and Singular using pexpect deadlock on aarch64. Sage sends a command and receives an answer which does not finish with a new command prompt and keeps waiting. From the point of view of the child process, it sent everything and is waiting for a new command. So there are ~20 tests which idle until the ofBorg timeout hits, and it's not always the same tests.

The first time this happened on a PR was in June 25th (https://github.com/NixOS/nixpkgs/pull/178895, but at the time I thought it was the Giac intermittent timeout, which sometimes happens on x86_64 too). It was fine on May 27th (https://github.com/NixOS/nixpkgs/pull/175044). I tried figuring out what changed using an Oracle Cloud machine, but to my surprise even Sage 9.3 tests were hanging on an old Nixpkgs checkout. I can only assume this was always failing on some machines (I think @timokau mentioned something similar when I added a tachyon workaround in #117465) and something must've changed in the ofBorg builders in May/June (Kernel? Hardware? Who knows). I filed https://trac.sagemath.org/ticket/34297 with my findings, but I couldn't think of a good way to proceed with the investigation.

As far as I know there are no blockers for merging, and the update was really painless this time as you can see by the diff.
