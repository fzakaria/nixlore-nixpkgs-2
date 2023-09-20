From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel doesn't include diff
Date: Wed, 20 Sep 2023 21:26:57 +0000
Message-ID: <249846.c1728449599@nixpkgs.nixlore.dev>
In-Reply-To: <249846@nixpkgs.nixlore.dev>
References: <249846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249846#issuecomment-1728449599
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have recently come across a target that needs `cmp` and found this issue.

It's neat to add `diffutils`, but is there a nice way to add arbitrary paths to a specific Bazel invocation? I have a build script (GMP, pulled in as a dependency of the `rug` crate), which expects `gnum4`. I don't expect this to be a Bazel dependency, but I need to make `m4` available to this dependency.

Having some environment variable like `NIX_BAZEL_EXTRA_PATH` or whatever would be helpful here.
