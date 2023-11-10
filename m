From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: use $NIX_BUILD_TOP instead of hardcoding /build/
Date: Fri, 10 Nov 2023 17:39:38 +0000
Message-ID: <259620.c1806152682@nixpkgs.nixlore.dev>
In-Reply-To: <259620@nixpkgs.nixlore.dev>
References: <259620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259620#issuecomment-1806152682
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nix-prefetch-git` as a script, `$NIX_BUILD_TOP` is (usually) unset, causing this to symlink `/.netrc` into the temporary HOME. We need a way for the stand-alone script version of `nix-prefetch-git` to work with standard netrc locations.
