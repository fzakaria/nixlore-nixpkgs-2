From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Wed, 07 Apr 2021 07:22:43 +0000
Message-ID: <112928.c814671267@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-814671267
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compiling twice on the same machine gets me the same result, but I still get variation between builds on two different machines. So it's not the compilation ordering

Making sure I'm understanding you correctly: you were testing with `-j1` and without the changes proposed in this PR, right?

So your experiment was intended to see if adding `-j1` would make gcc reproducible without the changes proposed in this PR, and it showed that `-j1` is not sufficient, and apparently there's still entropy coming from somewhere?

(I would like to see this PR merged, continuing work on adding PGO back in a deterministic way in parallel)
