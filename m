From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Mon, 07 Dec 2020 00:35:22 +0000
Message-ID: <105846.c739597301@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#issuecomment-739597301
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to clarify, I would just have to run `nixpkgs-review pr 105846` and wait for a while to see if there's any other packages that are colliding?

@rb2k Yes, though I usually use the `NIX_PATH=nixpkgs=. nixpkgs-review pr --checkout commit 105846`; the `--checkout` option makes sure that it uses _exactly_ the commit in your PR, instead of putting your PR on top of current `master` (thus being more reproducible).

> is that something that ofbord would already have done as well?

Ofborg only builds the packages at the beginning of your commit messages, or what is manually started by `@grahamcofborg build package1 package2` github comments. `nixpkgs-review` builds everything that is recursively changed by your change.

For example, if you change glibc, then ofborg will build glibc, and nixpkgs-review will build the world.
