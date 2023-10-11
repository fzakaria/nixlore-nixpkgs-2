From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_15 (and others)
Date: Wed, 11 Oct 2023 09:31:47 +0000
Message-ID: <260304.c1757260115@nixpkgs.nixlore.dev>
In-Reply-To: <260304@nixpkgs.nixlore.dev>
References: <260304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260304#issuecomment-1757260115
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the broken package, maybe there is a fix we can send to the Debian package maintainer?

Nonetheless, Debian might not be the only case that is affected by the sandbox issue, and if nix has that option, we should not ship packages that break when people use it.

This goes especially for LLVM. Apparently, when trying to use the old Debian nix package to bootstrap a newer version (e.g. using `nix-env --option substitute false --install --attr nixpkgs.nix`) from `nixpkgs`, it tries to build LLVM as a dependency, effectively making this issue a blocker.

IMHO, `nixpkgs` should at least have the option to disable that failing test as long as it cannot be successfully ran with the sandbox disabled.
