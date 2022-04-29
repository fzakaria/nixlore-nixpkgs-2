From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Fri, 29 Apr 2022 08:37:46 +0000
Message-ID: <170857.c1113035516@nixpkgs.nixlore.dev>
In-Reply-To: <170857@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1113035516
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is looking really promising.

I have verified that with this PR, the tests for `goffice` pass.  Meaning that if this merges, #170567 can be reverted.

I am optimistic that this is going to save us having to scatter a ton of `doCheck = !stdenv.hostPlatform.isPower64`'s all over the codebase wherever a package's test involves floating point rounding behavior.
