From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building swift fails
Date: Tue, 28 Jul 2020 15:23:55 +0000
Message-ID: <93919.c665105942@nixpkgs.nixlore.dev>
In-Reply-To: <93919@nixpkgs.nixlore.dev>
References: <93919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93919#issuecomment-665105942
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the Python warning is actually benign. I see a build error related to a change in the handling of `CFLAGS`. Commit f3f7612a409e4ebbec634ab7f20e094f206d396a appears to break it for me. I can offer a [workaround](https://github.com/mroi/nixpkgs/tree/patch-swift-cflags), which you can try like this:
```
NIX_PATH=nixpkgs=https://github.com/mroi/nixpkgs/archive/patch-swift-cflags.tar.gz nix-shell -p swift
```
But I am not sure what the proper fix is. I would like to ask @Ericson2314 for comment.
