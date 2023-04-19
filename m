From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Wed, 19 Apr 2023 11:18:00 +0000
Message-ID: <224834.c1514558097@nixpkgs.nixlore.dev>
In-Reply-To: <224834@nixpkgs.nixlore.dev>
References: <224834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834#issuecomment-1514558097
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should consider having alternate functions with cleaner semantics in the future:
> 
> * `isDirectory :: Path -> Bool`: Returns `true` _iff_ the path is a directory, following symlinks. An error is thrown if the path doesn't exist.
> * `isFile :: Path -> Bool`: Returns `true` _iff_ the path is a file, following symlinks. An error is thrown if the path doesn't exist.

That's good. How about this?

* `isDirectory :: Path -> Bool`: Returns `true` _iff_ the path is a directory, following symlinks. An error is thrown if the path doesn't exist.
* `existsDirectory :: Path -> Bool`: Returns `pathExists f && isDirectory f`
* same for `*File`

`existsDirectory` is just a rename of `pathIsDirectory`, but less ambiguous.
