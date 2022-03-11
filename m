From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: specify RUBY_REVISION
Date: Fri, 11 Mar 2022 03:07:39 +0000
Message-ID: <161801.c1064727080@nixpkgs.nixlore.dev>
In-Reply-To: <161801@nixpkgs.nixlore.dev>
References: <161801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161801#issuecomment-1064727080
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial change was the make the smallest possible change to fix the value of `RUBY_REVISION`. Now that I've had more time to look at this, I think I prefer always building from the tarball which includes a pre-generated value. I don't see any value to building from git, but if I'm missing something important please let me know.

The build failures from the tarball are all related to installing the bundled gems. The current nixpkgs build does not include the bundled gems (they're not included in the git repo). "Bundled" gems are not guaranteed to be present in a ruby install (unlike "Default" gems). If we always build from the tarball and skip the bundled gems, we can simplify the build and get a correct `RUBY_REVISION` from upstream.
