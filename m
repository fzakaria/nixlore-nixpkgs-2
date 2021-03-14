From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extend nix-prefetch-git to support passing tree hashes as "rev"
Date: Sun, 14 Mar 2021 16:27:36 +0000
Message-ID: <104714.c798936322@nixpkgs.nixlore.dev>
In-Reply-To: <104714@nixpkgs.nixlore.dev>
References: <104714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104714#issuecomment-798936322
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @primeos. For completeness, there have been a couple other issues mentioning regressions:

https://github.com/NixOS/nixpkgs/issues/115145
https://github.com/NixOS/nixpkgs/issues/113926

I'm not sure what the best fix is. We could revert this if it's causing major problems.

FWIW, we could restore the old behavior by handling the `"$object_type" == "tag"` case like you mentioned and also catching any exceptions from `git cat-file`. But maybe that would just be papering over the problem.
