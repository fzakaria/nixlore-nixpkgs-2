From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: Don't use GitHub API for PR diff.
Date: Wed, 01 Dec 2021 00:03:30 +0000
Message-ID: <147625.c983138282@nixpkgs.nixlore.dev>
In-Reply-To: <147625@nixpkgs.nixlore.dev>
References: <147625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147625#issuecomment-983138282
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These sorts of problems is why I switched to using the simpler github API.

Now I see :D

> I think if we're going to try this again it will need to be tested much more prior to merging so we don't unnecessarily annoy other contributors.

I was not awake at merge time otherwise I would've looked too. But it seems like you resolved it pretty quickly.

There is really bad documentation on which of the branches is what at which time (e.g. does the base branch get updated on check run or when?) etc.

I was just testing a bit and I think pretty weird shit happens additionally: The base branch of https://github.com/mohe2015/nixpkgs/pull/21 only contains https://github.com/mohe2015/nixpkgs/commit/a6e493123cdb85687b0d0ba7fd876a3eff734fc6  but to me it seems like it cat's the changed_files file in https://github.com/mohe2015/nixpkgs/runs/4374828551?check_suite_focus=true although I only added that change in a different branch. Maybe I'm looking wrong but to me this looks incorrect. (The output is interleaved for some reason)

I'm pretty sure though I found a mistake I just need to find out how to fix it.

Also annoying to run the checks as you have to rebase and push and stuff.
