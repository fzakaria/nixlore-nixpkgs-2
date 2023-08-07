From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: add a section about including patches
Date: Mon, 07 Aug 2023 20:48:52 +0000
Message-ID: <246766.c1668559150@nixpkgs.nixlore.dev>
In-Reply-To: <246766@nixpkgs.nixlore.dev>
References: <246766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246766#issuecomment-1668559150
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If patches are to become the one and true sanctioned approach favored over `substituteInPlace`, then I would strongly suggest creating/recommending tooling to aid maintainers in rebasing and maintaining such patches. If my reading of the sentiment in this PR is wrong then please overlook this comment.

Maintaining patches in nixpkgs is not a fun task, especially for large and active repos. It usually requires you to check out the project repo, apply the patch, then rebase it onto master.

Package repositories like FreeBSD Ports offers [a better patching story](https://docs.freebsd.org/en/books/porters-handbook/slow-porting/#slow-patch):
It quickly allows you to check out a writeable version of the package source, where you can muck about and make changes you want, as long as you remember to `cp file-to-change{,.orig}` first. In nixpkgs, simply building `mypackage.src` doesn't help since the contents of the resulting `result` is read-only, and there is no version control information there to aid the rebase.

The result is that many maintainers favor substitueInPlace over patches, simply because they are far easier to maintain.
