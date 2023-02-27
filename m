From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lld: build with 2M stack size on musl
Date: Mon, 27 Feb 2023 18:43:54 +0000
Message-ID: <218657.r1316234184@nixpkgs.nixlore.dev>
In-Reply-To: <218657@nixpkgs.nixlore.dev>
References: <218657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218657#pullrequestreview-1316234184
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Subjective (and something I should have raised on the original PR or in the LLVM 15 PR) so feel free to ignore:

I'd really appreciate a comment here explaining why this is necessary (perhaps with a link to [this](https://wiki.musl-libc.org/functional-differences-from-glibc.html#Thread-stack-size) (and maybe [this](https://bugs.webkit.org/show_bug.cgi?id=225099)/[this](https://gitlab.alpinelinux.org/alpine/aports/-/issues/11086)) and a short snippet saying that the `pkgsMusl.firefox` needs this -- or even just a link to #191372).

IMO it's a little hard to infer why this is needed from the surrounding context and while all the details _are_ definitely still available in PR comments/commit messages, with our "copy the previous `llvmPackages`'s files" flow it takes a bit of effort to map back to the original commit (though I guess having `llvmPackages_git` and keeping it up to date remedies this, somewhat).

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
