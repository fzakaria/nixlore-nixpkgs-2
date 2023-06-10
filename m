From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function `rebuildDependencyClosure` that produces an efficient closure for offline rebuilds
Date: Sat, 10 Jun 2023 16:49:39 +0000
Message-ID: <180529.c1585732536@nixpkgs.nixlore.dev>
In-Reply-To: <180529@nixpkgs.nixlore.dev>
References: <180529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180529#issuecomment-1585732536
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `builtins.unsafeDiscardOutputDependency` in order to avoid downloading every output all the way up to bootstrap blobs;

I think this can be achieved by querying the closure in the same derivation that computes the closure difference stuff.
That way the deluge of transitive dependencies is not scanned as output, and not everything needs to be downloaded.

> * then compute the paths;
> * then treat them as proper dependencies once more.

I've previously found that Nix is eager to check for paths from the whole derivation closure, even if those should in theory not be known to the current derivation. Therefore this item may not be an obstacle?
