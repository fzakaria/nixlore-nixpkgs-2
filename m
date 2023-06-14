From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: add licensing details
Date: Wed, 14 Jun 2023 09:33:08 +0000
Message-ID: <146392.c1590842522@nixpkgs.nixlore.dev>
In-Reply-To: <146392@nixpkgs.nixlore.dev>
References: <146392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146392#issuecomment-1590842522
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm not sure why I drafted it. I guess to make sure mono maintainers had plenty of time to review it in case of a fly-by review + merge

I'm pretty sure these details still remain relevant according to the docs I listed in the comments but both gentoo and arch have some licenses that are missing.
I'm inclined to ignore arch as they don't even include MIT/ISC but that is clearly the main license

For gentoo the missing licenses are `LGPL-2.1 GPL-2 NPL-1.1 Ms-PL GPL-2-with-linking-exception IDPL`

Firstly for licenses they all exist in `licenses.nix` apart from the gpl2 with "linking-exception", [IDPL](https://gitweb.gentoo.org/repo/gentoo.git/plain/licenses/IDPL) and [NPL](https://gitweb.gentoo.org/repo/gentoo.git/plain/licenses/NPL-1.1)

It looks like any reference to NPL is actually MPL
https://sourcegraph.com/github.com/mono/mono/-/blob/LICENSE?L399

There is general mention of GPL and explicit mention of GPLv2 once
https://sourcegraph.com/github.com/mono/mono/-/blob/LICENSE?L31

There is an LGPL mention here but it's v3:
https://sourcegraph.com/github.com/mono/mono/-/blob/mcs/tools/sqlmetal/src/DbLinq/Test/Providers/THIRD-PARTY-NOTICES.TXT?L18

There are a handful of general mentions of LGPL as being the license for some original code but they say they port is under MIT (not sure if that flys with GPL certainly 3 but :shrug:)
https://sourcegraph.com/github.com/mono/mono/-/blob/mcs/class/System.Data/Test/THIRD-PARTY-NOTICES.TXT?L35-36 (and others)

Looks like Fedora goes with just MIT https://support.atlassian.com/jira-software-cloud/docs/manage-epics-in-team-managed-projects/

---

So TL;DR:
I think what this PR proposes is pretty accurate and I can undraft it after some changes

Since GPLv2 is explicitly mentioned at one point in the LICENSE file I can add that one in too.
Not too sure about adding LGPL.
NPL seems covered by MPL 1.1 which is explicitly mentioned so I can add that.
And there were no matches for IDPL or "Initial Developer" outside of references in the MPL part
MSPL/Microsoft Public License is mentioned so I should add that too.

None of these licenses would mark mono unfree so wouldn't affect how the package is consumed outside of people who are explicit with the licenses they accept
