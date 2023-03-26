From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc96: bump memory and parallel
Date: Sun, 26 Mar 2023 23:12:20 +0000
Message-ID: <223284.c1484255291@nixpkgs.nixlore.dev>
In-Reply-To: <223284@nixpkgs.nixlore.dev>
References: <223284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223284#issuecomment-1484255291
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchPatch` is generally preferable to overriding the source of a package.  This is because when a package is updated on Hackage, `fetchPatch` will generally start failing, which indicates to us we can remove the patch.  But if you override the source, then we don't get any indication that the source override should be removed.

There are also a bunch of options you can pass to `fetchPatch` to pull out exactly the files you want.  Here's an example.  Would something like this help?

https://github.com/NixOS/nixpkgs/blob/2d30d94721f14b4a799743a8955b4e2ed4b50576/pkgs/tools/text/difftastic/default.nix#L26

If this doesn't work, then you might be able to override the source of the package, but use a version assertion like the following:

https://github.com/NixOS/nixpkgs/blob/49d835a29f6b4f033aaa2a6fb303bda422e28650/pkgs/development/haskell-modules/configuration-common.nix#L2116
