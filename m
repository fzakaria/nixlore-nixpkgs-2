From: "hinshun" <hinshun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Tue, 28 Feb 2023 16:27:35 +0000
Message-ID: <207893.r1318026874@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#pullrequestreview-1318026874
X-GitHub-Login: hinshun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're been experimenting with this patch internally with positive results. Compared to the other solutions, this one has a few advantages:
- [Shrinkwrapping](https://github.com/NixOS/patchelf/pull/357) or [setting absolute sonames](https://github.com/fzakaria/nix-harden-needed) causes issues in a local development workflow (outside of nix) where the same shared object from two different nix closures will both be loaded
- LD_LIBRARY_PATH and LD_PRELOAD continue to function, this is very important for us in existing local / debugging workflows

Without the suggestions in this review, I'm seeing page/section alignment errors from `ld`.
