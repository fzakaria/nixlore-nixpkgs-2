From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FetchFromGitHub doesn't support branch names when using fetchgit
Date: Mon, 18 Jul 2022 10:55:19 +0000
Message-ID: <181935.c1187062633@nixpkgs.nixlore.dev>
In-Reply-To: <181935@nixpkgs.nixlore.dev>
References: <181935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181935#issuecomment-1187062633
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the behavior you are experiencing is intended, with maybe a suboptimal error message because the branch ref may be updated to point to another commit, making the fetch result non-reproducible. Adding a `branchName` parameter to `fetchFromGitHub` is not a good idea, I think, because there would be no equivalent for the `fetchzip` case (except if a custom fetcher was added that did some GitHub API checks).

The assert would be possible in theory, but I'm not sure if it's worth it and how it would affect eval time.
