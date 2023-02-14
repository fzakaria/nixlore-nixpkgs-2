From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages3.gdtoolkit: fixup loose lark dependency
Date: Tue, 14 Feb 2023 10:27:16 +0000
Message-ID: <216280.r1297266732@nixpkgs.nixlore.dev>
In-Reply-To: <216280@nixpkgs.nixlore.dev>
References: <216280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216280#pullrequestreview-1297266732
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Have you checked that the gdtoolkit tools still work?
Upstream says they use an older version of lark since newer versions had incompatible changes in the past: https://github.com/Scony/godot-gdscript-toolkit/issues/199#issuecomment-1422948469

Perhaps you could add `pytestCheckHook` so the tests are run. There is a comment that the tests need to run pip, but I don't think that's the case: According to https://github.com/Scony/godot-gdscript-toolkit/blob/master/tox.ini they only need pytest and hypothesis. I actually tried adding `pytestCheckHook` and there are some failing tests, but I can't say whether those are new failures.
