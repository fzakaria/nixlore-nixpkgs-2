From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compile splicing should be preserved in .override, .overrideAttrs, .withPackages, etc
Date: Wed, 04 Aug 2021 12:03:35 +0000
Message-ID: <132651.c892601030@nixpkgs.nixlore.dev>
In-Reply-To: <132651@nixpkgs.nixlore.dev>
References: <132651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132651#issuecomment-892601030
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we can't make this work, we'll have to recommend putting every overridden package back into the nixpkgs fix-point so splicing can pick up on it. That leads to many ad-hoc attributes, which might be considered not to be a good thing. Perhaps these could be local to a callPackage invocation somehow? `callPackageWithLocals localPackages packageFn args` or something.
