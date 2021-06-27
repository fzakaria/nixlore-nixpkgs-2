From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backport action: Automatically delete old branches
Date: Sun, 27 Jun 2021 00:10:46 +0000
Message-ID: <128105.c869077504@nixpkgs.nixlore.dev>
In-Reply-To: <128105@nixpkgs.nixlore.dev>
References: <128105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128105#issuecomment-869077504
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the project settings there is "Automatically delete head branches" which may also work. Description is "After pull requests are merged, you can have head branches deleted automatically." and it notes "Deleted branches will still be able to be restored."

This won't work because there are branches which would briefly (multiple hours) be head branches, but have PRs targeted against them, like `haskell-updates`. Deleting such a branch results in all PRs targeted against it being deleted.
