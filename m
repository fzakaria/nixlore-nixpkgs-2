From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: patch updates
Date: Fri, 13 Nov 2020 16:21:49 +0000
Message-ID: <101636.c726857343@nixpkgs.nixlore.dev>
In-Reply-To: <101636@nixpkgs.nixlore.dev>
References: <101636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101636#issuecomment-726857343
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pytest-testmon 1.0.2 -> 1.0.3 included in this change appears to fail consistently.

I'm no python programmer, but indeed looking at the [PyPI package](https://pypi.org/project/pytest-testmon/#files), `test/test_core.py:131` expects `filenames_fingerprints` to contain 5 elements, but the query at `testmon/testmon_core.py:267` only selects 4.

I don't see any tests in the source repo at https://github.com/tarpas/pytest-testmon, though, so it's unclear to me where these tests actually come from...
