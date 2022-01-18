From: "rail" <rail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Tue, 18 Jan 2022 00:19:02 +0000
Message-ID: <152626.c1014968931@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1014968931
X-GitHub-Login: rail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like it is trying to call git-grep, but the working directory is not a git repo because it is downloaded from the release tarballs? I'm not 100% sure this is actually breaking the build though.

Yup, sounds like it's `git grep`. It should be probably replaced with `grep` with all kind of excludes, so it doesn't grep in `.git` and bazel-generated directories.

Or maybe you just don't regenerate that file at all. Maybe something like https://gist.github.com/rail/34e3ccf2ded494aad934648b9030adb5
