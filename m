From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sat, 28 Aug 2021 09:14:57 +0000
Message-ID: <128749.c907598730@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-907598730
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/136022 is a promising technique for testing fetchers.

> Enforcement in Nix happens, but in a very narrow way. If you forget to update the hash, you will be using stale dependencies, unknowingly, until "hopefully" someone else tries to build it without your store or binary cache failing the fetcher, detecting the problem.

I don't think we should use it to solve this problem though, because all these dependencies will be re-fetched and stored at distinct paths, polluting the binary cache. This would happen even when the actual output is unchanged.

It is suitable for writing a few test cases for this fetcher though, which can be run reliably via `nix-build` and ofborg without having to worry about bad cache hits.
