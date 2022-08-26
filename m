From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Fri, 26 Aug 2022 10:03:00 +0000
Message-ID: <188280.c1228306046@nixpkgs.nixlore.dev>
In-Reply-To: <188280@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#issuecomment-1228306046
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the python 3.10 fix for picobox is already in master, there just hasn't been a release yet. I `fetchpatch`'ed the patch and removed the python 3.9 restriction.

Likewise, `sphinx-mdinclude` [docutils support was fixed too](https://github.com/amyreese/sphinx-mdinclude/issues/8), so no need to ship a downstream patch in nixpkgs, we can fetchpatch this commit too.

In both cases, I linked to the issue/comment asking for a release containing the fixes.

I'd like to wait until https://github.com/cilium/openapi/pull/1 is merged before merging this PR in, so we can point to the final commit there, too.
