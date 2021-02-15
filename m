From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook: Split disabledTestFiles on whitespace
Date: Mon, 15 Feb 2021 04:19:40 +0000
Message-ID: <113153.c778926377@nixpkgs.nixlore.dev>
In-Reply-To: <113153@nixpkgs.nixlore.dev>
References: <113153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778926377
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive me since my understanding of this issue and the surrounding concerns is limited and there are a bunch of different PRs and branches (staging vs. master etc) that are relevant here.

I just want to summarize my takeaways to see if we're all on the same page.

1. My understanding is that, as @SuperSandro2000  and @mweinelt said, this PR -- i.e. 59d5856f155764b180edc9815e8bd67893a160b4 -- is a duplicate of  @mweinelt's work in 83fc56386bec49007db39a4abd48f66217106840 and #110700 which was already merged into staging (and now in staging-next). This PR should not be merged in any form.
2. However, the discussion (really the contributions from @jtojnar) in this PR has brought forward an important point: the solution that was merged into staging in 83fc56386bec49007db39a4abd48f66217106840 / #110700 contains a bug.
3. The bug relates to how lists of strings in the nix language are converted into bash strings and then subsequently may or may not be split on whitespace within the bash builder. This bug will prevent the `disabledTestFiles` (or `disabledTestPaths` in the terminology of #113167) feature from working correctly if any of the files contain whitespace characters.
4. One way of solving this bug is by, as @jtojnar said, "emulat[ing] `__structuredAttrs` by unambiguously encoding the attribute into a string in buildPythonPackage and then decoding it into a bash array at the beginning of the builder" as described in these comments: https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778841244, https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778842645, https://github.com/NixOS/nixpkgs/pull/113153#issuecomment-778844173.
5. Although (4) is a bit complicated to implement, there is no alternative which would allow the `disabledTestFiles`/`disableTestPaths` feature to work in situations in which there are multiple paths in the array that might contain whitespace.
6. We should probably implement solution (4) before the next release so that, as @jonringer says, "we don't have to support a broken paradigm."

That's my takeaway, as far as I understand it. The action item would be to close this PR and open a new PR that implements (4). But maybe I'm misunderstanding, so I just wanted to lay it out.
