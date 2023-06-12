From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/top-level: change extraDependencies from packages to paths
Date: Mon, 12 Jun 2023 10:44:43 +0000
Message-ID: <237259.c1587071930@nixpkgs.nixlore.dev>
In-Reply-To: <237259@nixpkgs.nixlore.dev>
References: <237259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237259#issuecomment-1587071930
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because there's no "store path or descendant" type.

We could call that `types.pathInStore` perhaps.


> Honestly I'm not sure why anyone would ever use `types.package` at this point.

Packages and paths *should* be treated differently, because packages can have multiple outputs. I'm pretty sure `extraDependencies` doesn't treat packages like packages. What even is the implied usage for those packages? Should it keep `.doc`? Does that even make sense? We should probably rename it to `extraPaths`, so that you can guess the behavior correctly, as it effectively just takes the `outPath`.
