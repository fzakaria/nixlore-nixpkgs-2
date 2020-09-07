From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] castor, gitAndTools.git-interactive-rebase-tool, the-way: disable checks
Date: Mon, 07 Sep 2020 16:08:59 +0000
Message-ID: <97347.c688414676@nixpkgs.nixlore.dev>
In-Reply-To: <97347@nixpkgs.nixlore.dev>
References: <97347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97347#issuecomment-688414676
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq If I remember correctly, the tests for `git-interactive-rebase-tool` sporadically fail unless `--test-threads` is set to `1`. See https://github.com/MitMaro/git-interactive-rebase-tool/issues/172#issuecomment-581161373. I don't know if this has since been fixed, but if it hasn't, do the current settings mean that a user with `NIX_BUILD_CORES` set to e.g. 4 will experience failing tests while trying to build this package?

EDIT: Ah, nevermind, I didn't spot the `doCheck = false`. LGTM.
