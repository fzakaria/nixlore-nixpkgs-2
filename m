From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Thu, 15 Sep 2022 21:57:38 +0000
Message-ID: <190219.c1248675180@nixpkgs.nixlore.dev>
In-Reply-To: <190219@nixpkgs.nixlore.dev>
References: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219#issuecomment-1248675180
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! This is looking really nice. I do wonder, is there any reason it's marked as a draft right now? I understand it was marked as such previously because of potential darwin regressions, but that should not be an issue anymore now I believe.

One point of improvement I see is potentially switching to `xq` for the xml parsing. That has the same syntax as `jq`, which is nice because we depend on that for parsing networking requests already. I believe that would make understanding this script more accesible, as the amount of program-specific syntax is reduced.

> It'd be better if the changes related to the powershell gallery support and the cleanup were separate PRs

Agreed. We should make improvements more incrementally to avoid regressions, which makes bisecting simpler if they do occur.

> I find this code difficult to work with without the cleanup, so they'd be layered PRs if so -- one dependent on the other, and that would potentially add a great deal of latency to the merge process.

In my opinion your best move is just branching off of this PR for the powershell API commit. I'd say that would decrease the time needed to get this merged, it's one less target to test/review. As the powershell commit is fairly simple at that point it should be a quick merge anyways.
