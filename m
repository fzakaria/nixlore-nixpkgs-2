From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Mon, 22 Feb 2021 07:55:04 +0000
Message-ID: <113713.c783170006@nixpkgs.nixlore.dev>
In-Reply-To: <113713@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#issuecomment-783170006
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs is a tree, not a list; "`import any package from pkgs/`" isn't so simple. It's similar to listing all files in a FS; you have recurse into subfolders and aggregate a list of all the files you find there.  
The problematic bit are these package subsets, not packages.

There is currently no way of knowing whether an attr of pkgs is a package or a subset of packages. (..or a function, broken or even evaluable, see https://github.com/NixOS/nixpkgs/issues/107539)

We need to tell Nix which attrs of pkgs are subsets and should be recursed into by setting `set.recurseIntoAttrs` on all of them which is precisely what this file does.  
The problem we face is that we now have sub-subsets too which need to be declared somehow.
