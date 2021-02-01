From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 07:27:36 +0000
Message-ID: <105439.c770635504@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770635504
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now a lot of hashes are changing when bazel updates. Would that cause problems when Darwin uses another version? If so I would suggest to mark it broken for now.

I don't think we should read too much into the broken packages for Python in this PR. These are due to the dependency chain that @avdv is trying to unwind. An alternative to the changes that have been made here is to have `bazel_3` remain Bazel 3.3.1 and introduce `bazel_3_7` and then a different PR to make the changes necessary to the libraries to use Bazel 3.7.2 and flip the default bazel_3 to become Bazel 3.7.2.

We do have a working version on Bazel 4.0.0 on Darwin here btw:
https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770486822

I imagine the same approach will work here as well.
