From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Tue, 06 Apr 2021 20:58:19 +0000
Message-ID: <118661.c814436163@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-814436163
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit rot is a potential downside with using pull requests that are not immediately merged (the PR can become invalid due to another PR being merged), along with the need to manage dependencies between PRs.

Imagine if you make a pull request A, and then you make a pull request B that depends on A.

Now, while you are waiting for review/having someone review your code, pull request C is merged into master.

As a result you might need to update both pull request A and B to be compatible with C.

---

Considering nixpkgs gets [~500-1200 commits per week](https://github.com/NixOS/nixpkgs/graphs/commit-activity), this could quickly become a problem if the PRs remain open for several hours.
