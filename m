From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Mon, 28 Aug 2023 17:15:21 +0000
Message-ID: <250963.c1696055549@nixpkgs.nixlore.dev>
In-Reply-To: <250963@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#issuecomment-1696055549
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I cannot reproduce this eval performance improvement (at least not by just instantiating a combined full scheme once). In fact, we appear to have a recent regression:

Instantiatiating `texlive.combined.scheme-full`  takes:
this PR:  2.1s
current master: 2.0s
after [bin containers](https://github.com/NixOS/nixpkgs/commit/aa725d5a5bc3e782cf7cb872616c9c3cf5330162): 1.8s
before bin containers, 1.5s

Bisect between the bin containers and master is running.
