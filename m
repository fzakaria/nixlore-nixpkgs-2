From: "nmeum" <nmeum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: fix build of nano variant on non-ARM architectures
Date: Fri, 30 Jun 2023 17:30:17 +0000
Message-ID: <239561.c1614962454@nixpkgs.nixlore.dev>
In-Reply-To: <239561@nixpkgs.nixlore.dev>
References: <239561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239561#issuecomment-1614962454
X-GitHub-Login: nmeum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I can still successfully build `pkgsCross.aarch64-multiplatform.newlib` even though the output is empty. I also can't figure out why the `find(1)` based check doesn't work as it should.

This was caused by the fact that the find invocation was only run for the nano variant. Updated the MR accordingly to execute find unconditionally. With these changes `nix-build -A pkgsCross.aarch64-multiplatform.newlib` fails here with "$out is empty" (could remove the error message if it is not deemed helpful).
