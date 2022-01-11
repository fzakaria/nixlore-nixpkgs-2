From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: remove qt for x86_64-darwin due to build issues with qt
Date: Tue, 11 Jan 2022 13:01:29 +0000
Message-ID: <153113.c1009942273@nixpkgs.nixlore.dev>
In-Reply-To: <153113@nixpkgs.nixlore.dev>
References: <153113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153113#issuecomment-1009942273
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl, FWIW, AFAICT this is because many projects put the current directory, which is usually the root of the repo, in the include paths. And since these `version` files occur in many repos, it causes a problem.

IMO whoever figured this include was fine to put in the standard library, figured wrong. I haven't come up with a better fix than renaming the `version` files until upstream does so.
