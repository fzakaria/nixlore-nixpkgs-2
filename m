From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm*Packages: fix output selection (lib.get*)
Date: Tue, 11 May 2021 09:03:45 +0000
Message-ID: <122554.c838115783@nixpkgs.nixlore.dev>
In-Reply-To: <122554@nixpkgs.nixlore.dev>
References: <122554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122554#issuecomment-838115783
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fallout from PR #111487.

Well, maybe the old generic logic around `lib.get*` could be improved, but I would certainly avoid trying to do that for 21.05.  If I remember right, this arose once upon a time, when multiple outputs were being introduced.  There was a desire for `nix-env` (and similar others like `buildEnv`) to choose some outputs for each package **unless** the user explicitly specified they want a particular output.  And that's how we ended up with the output selections _everywhere_ working like this: if you select output once, further calls to `lib.get*` won't change that choice.
