From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: revert #221707 if stdenv.hostPlatform.isPower
Date: Thu, 20 Jul 2023 04:32:57 +0000
Message-ID: <244436.c1643143162@nixpkgs.nixlore.dev>
In-Reply-To: <244436@nixpkgs.nixlore.dev>
References: <244436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244436#issuecomment-1643143162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should just keep this unconditionally

The conditional fixes https://github.com/NixOS/nixpkgs/issues/224694

> Also, do you know why the built kernel includes the sources path at all?

It's normal.  The problem is that #221707 changed us from building source that was unpacked into `$NIX_BUILD_TOP` (which is always `/build/` for sandboxed builds, and is outside of `/nix/store` so it doesn't generate references) to building from source that is already unpacked into `/nix/store`.

It's pretty weird to unpack the source into `/nix/store` and build from there.  That's not how the standard builder works.

> That sounds like a reproducibility nightmare for more conventional distros...

Modern conventional distros build in a sandbox just like we do, and their source is unpacked into exactly the same path within that sandbox for every build.  Basically inside the sandbox, the path to the source is always `/build/source` or something like that.
