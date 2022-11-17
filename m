From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: prune and improve examples
Date: Thu, 17 Nov 2022 17:09:11 +0000
Message-ID: <139895.c1318946405@nixpkgs.nixlore.dev>
In-Reply-To: <139895@nixpkgs.nixlore.dev>
References: <139895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139895#issuecomment-1318946405
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you copy a self-referential path to the root, the original store path must still be added, in order to satisfy the self-reference. This generally wastes space.

`buildEnv` does not suffer from this problem, because it probably does not create such outputs that refer to themselves by path, and even if it did, only some symlinks would end up in the store, which would be an insignificant use of space.

`buildLayeredImage` implicitly adds this indirection with `symlinkJoin`, so it doesn't suffer from the same problem.

Perhaps the functions could be harmonized, so that both support `copyToRoot` and a new `symlinkToRoot` based on `symlinkJoin`.
