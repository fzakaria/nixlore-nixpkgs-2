From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add .envrc
Date: Thu, 03 Mar 2022 16:01:02 +0000
Message-ID: <162462.c1058196715@nixpkgs.nixlore.dev>
In-Reply-To: <162462@nixpkgs.nixlore.dev>
References: <162462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162462#issuecomment-1058196715
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> export NIX_PATH=nixpkgs=$PWD/nixpkgs
> ```

I care most about that line. I specify it manually sometimes, with `-I nixpkgs=`, but that's a pain.

I suppose there may be some variability and personal preferences in the rest of the file. Perhaps we could source an optional `.envrc.local` file for personal purposes, which we do gitignore?

I'd also like to have `nixpkgs-fmt` in there by default, but it's unclear where it should come from, as the one in nixpkgs itself is subject to all changes you make to the nixpkgs project, which may not be buildable at all stages. We should probably leave nix-shell-like functionality out of scope.

@psydvl Sorry for scope-jacking your PR, but perhaps you'll be happy to know that you can also add non-committed ignores in `.git/info/exclude`
