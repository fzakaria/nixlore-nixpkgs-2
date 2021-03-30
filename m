From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: fix missing library for PlistBuddy
Date: Tue, 30 Mar 2021 18:23:30 +0000
Message-ID: <117967.c810478774@nixpkgs.nixlore.dev>
In-Reply-To: <117967@nixpkgs.nixlore.dev>
References: <117967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117967#issuecomment-810478774
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get these symlink loops with current Nixpkgs master as well. It seems to be independent of my patch.

The symlinks are explicitly created here ([commit](https://github.com/NixOS/nixpkgs/commit/b5d529d52f956a9830d2aa3b1042071216c30d86)):
https://github.com/NixOS/nixpkgs/blob/776241d186de9aed6465882f9f2c6102709569ee/pkgs/development/tools/xcbuild/platforms.nix#L297
https://github.com/NixOS/nixpkgs/blob/776241d186de9aed6465882f9f2c6102709569ee/pkgs/development/tools/xcbuild/toolchains.nix#L29
https://github.com/NixOS/nixpkgs/blob/776241d186de9aed6465882f9f2c6102709569ee/pkgs/development/tools/xcbuild/wrapper.nix#L102
I would say they are there on purpose for tools expecting `/usr` in the path.
