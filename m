From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Sun, 03 Jul 2022 06:23:16 +0000
Message-ID: <179961.c1173020777@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1173020777
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To prevent the commit-being-reverted from making it to `master`.

To clarify: if the commit-being-reverted and the revert are merged to master in separate "batches", it will **not** break eval or any builds.  It **will**:

1. Cause *two* rebuild-everything's for people working at `master` instead of just one.
2. Perhaps cause some minor confusion when people see the `pname` of `coreutils` briefly change to `coreutils-stage4` and then back to `coreutils`.
 
Both of these are entirely my fault.

If neither of those is serious enough for a merge into `staging-next`, just say so and I'll change the base branch.  I don't have a good feel for what the threshhold is for targeting `staging-next`, although I guessed it might be lower in this case since the commit is a revert of something that hasn't yet reached `master`.  I may have guessed wrong there.
