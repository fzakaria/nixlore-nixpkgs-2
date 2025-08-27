From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life spidermonkey versions (78, 91, 102, 115, 128, 140)
Date: Wed, 27 Aug 2025 12:37:27 +0000
Message-ID: <157874.c3228037131@nixpkgs.nixlore.dev>
In-Reply-To: <157874@nixpkgs.nixlore.dev>
References: <157874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157874#issuecomment-3228037131
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:

78 and 102 are gone, 91's last dependant(couchdb3) has been switched to a different javascript engine, so there are no more 91 dependants in-tree.

As of this comment, 115 and 128 go EOL in about 3 weeks(16 September 2025). The remaining dependants:

- [x] ~~`spidermonkey_115`~~ Removed in #536695
	- [x] `plowshare`: https://github.com/NixOS/nixpkgs/pull/437494
	- [x] `zeroad`: Upstream seems willing to always use EOL versions >.> https://gitea.wildfiregames.com/0ad/0ad/issues/7662#issuecomment-113073
		- ~~means that we will be stuck with old spidermonkey versions until zeroad updates every time, since other dependencies should have moved on by then.~~
		- Above still applies, but since #492298 they have bumped to spidermonkey 128(so added to the list below)
- [x] `spidermonkey_128` https://github.com/NixOS/nixpkgs/pull/585016
	- [x] `libpeas2`
		- [x] Depends on `gjs`' spidermonkey version, can be upgraded once `gjs` is upgraded to 1.85.2(the version adding 140 support)
	- [x] `gjs`
		- [x] Unmerged patches in #435900, would suggest starting with or just cherry-picking those.
			- [x] glib update built and tested
			- [x] gjs patch built and tested
		- [x] PR open at #437764, currently broken due to test failures
	- [x] `cjs`
		- [x] Open upstream issue: https://github.com/linuxmint/cjs/issues/129
	- [x] `zeroad` https://github.com/NixOS/nixpkgs/pull/585016
	    - see above in spidermonkey_115 list
