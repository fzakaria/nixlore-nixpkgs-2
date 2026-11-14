From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.fetchgit not deterministic when fetching submodules
Date: Sat, 14 Nov 2026 19:47:07 +0000
Message-ID: <100498.c6883235929@nixpkgs.nixlore.dev>
In-Reply-To: <100498@nixpkgs.nixlore.dev>
References: <100498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100498#issuecomment-6883235929
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this issue. We already document that anyone using `leaveDotGit` -- including when it is implicitly enabled by `fetchSubmodules` or `deepClone` -- should clean up the `.git` directory in the `postFetch` stage, specifically because it's difficult to make the build deterministic otherwise.

I'd be very happy to see a PR to improve the behaviour here, but without any good and specific proposals for how we can make this better, I don't think having this issue hanging around benefits anyone.

Further, I expect this problem is going to get worse with the breaking changes that are coming with the impending Git v3 release. I've proposed a few options for handling that at https://github.com/NixOS/nixpkgs/issues/571319#issuecomment-6825530595. The option I personally prefer includes always deleting the `.git` directory to avoid exactly this problem.
