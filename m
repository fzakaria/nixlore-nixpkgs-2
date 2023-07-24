From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/fetchgit: fails with repository containing submodules when enabling `leaveGitDir` and `fetchSubmodules`
Date: Mon, 24 Jul 2023 14:14:45 +0000
Message-ID: <240797.c1648003254@nixpkgs.nixlore.dev>
In-Reply-To: <240797@nixpkgs.nixlore.dev>
References: <240797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240797#issuecomment-1648003254
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding `-type d` to both of these `find` instances:

https://github.com/NixOS/nixpkgs/blob/48273d596109a034cf154e450dee69705ca2d620/pkgs/build-support/fetchgit/nix-prefetch-git#L323-L329

But I ended up with a non-deterministic hash for some reason - every `nix build` run would result in a different hash.

Reverting #238733 does fix the issue though. @domenkozar, should we revert that commit until this is sorted out?
