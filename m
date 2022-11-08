From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some cross-compiled armv7l programs can't get stdout and stderr, causing segfaults
Date: Tue, 08 Nov 2022 15:15:58 +0000
Message-ID: <143791.c1307381793@nixpkgs.nixlore.dev>
In-Reply-To: <143791@nixpkgs.nixlore.dev>
References: <143791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143791#issuecomment-1307381793
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `R_ARM_COPY` patch fixes cross-compiled `zfs` on a recent `master` build. Cross-compiling `haskellPackages.hello` works, too. I don't know how to more thoroughly test the problem that prompted the patch in the first place.

The [bug thread mentioned in the patch](https://sourceware.org/bugzilla/show_bug.cgi?id=16177) has a recent update with [a new patch](https://sourceware.org/bugzilla/attachment.cgi?id=14399&action=diff). I tried applying it and rebuilding `zfs`, but [a dependency fails to build](https://gist.github.com/Majiir/d66d207772e1eb74f1fa04236bf797f1) with `unresolvable R_ARM_ABS32 relocation against symbol`.
