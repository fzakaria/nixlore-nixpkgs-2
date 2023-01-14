From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: disable tests which fail in the sandbox (no uid==1000)
Date: Sat, 14 Jan 2023 05:06:27 +0000
Message-ID: <210111.c1382663265@nixpkgs.nixlore.dev>
In-Reply-To: <210111@nixpkgs.nixlore.dev>
References: <210111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210111#issuecomment-1382663265
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why hasn't this been failing before?

I have two theories:

1. This only happens on `powerpc64le-linux`, in which case it is not a nixpkgs issue
2. Not all of my builders are running the latest `nix`, and some lack this commit: https://github.com/NixOS/nix/commit/2fde7e0108d70bcba64ebecc5e5c7ee2863e3446

I'm running some builds now to find out which one it is.  In either case I've draftified this PR and will remove it from the inclusion-set of https://github.com/NixOS/nixpkgs/pull/209870.

Does Hydra have the `uid-range` feature enabled?
