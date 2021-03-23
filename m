From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.13.5 -> 1.13.6 + reformatting
Date: Tue, 23 Mar 2021 21:34:51 +0000
Message-ID: <117405.c805278711@nixpkgs.nixlore.dev>
In-Reply-To: <117405@nixpkgs.nixlore.dev>
References: <117405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117405#issuecomment-805278711
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test gitea

> thus switch to the more compact fetchFromGithub helper

This doesn't seem to contain e.g. `node_modules`. Have you checked whether the UI is working fine with this change? (The test doesn't cover that IIRC).

> But as this is the defacto standard-formatter AFAIK, this needed to be done anyways at some point

However it's not mentioned anywhere in the contribution guidelines since we don't have a common coding standard.

I'm generally not a big fan of auto-formatters anymore since those make reviewing diffs (and also `git blame`) less useful IMHO. So if we change that, I'd prefer to have this in its own commit, then it's also immediately clear that you didn't have to touch e.g. the build script here and that it's only a purely cosmetic change :)
