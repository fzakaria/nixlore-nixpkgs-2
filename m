From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor pianoteq.
Date: Sun, 24 Sep 2023 13:40:48 +0000
Message-ID: <256927.c1732573078@nixpkgs.nixlore.dev>
In-Reply-To: <256927@nixpkgs.nixlore.dev>
References: <256927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256927#issuecomment-1732573078
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remove fetching binaries using provided login, because it's utterly inconvenient 

I went to great lengths to implement this because I find it utterly *convenient* :slightly_smiling_face: 

> exposes the password

This is done via environment variables just like `fetchFromGitHub` does (in fact I copied it from there), I don't see the problem?

> require the user to manually download the inputs.

I can see how some people would prefer this to having Nix downloading the binaries for them.
Instead of removing functionality I propose refactoring a bit to make the functions in here public (namely: `mkPianoteq`, `fetchPianoteqTrial`, `fetchPianoteqWithLogin`) so users can then easily build their own package in a couple lines instead of depending on nixpkgs being always up to date or needing to submit a PR for some version in particular.
