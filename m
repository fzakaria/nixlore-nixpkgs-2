From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{6,8}: work around output cycles on aarch64-darwin
Date: Sun, 01 Oct 2023 12:33:06 +0000
Message-ID: <258280.c1742067073@nixpkgs.nixlore.dev>
In-Reply-To: <258280@nixpkgs.nixlore.dev>
References: <258280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258280#issuecomment-1742067073
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpscholten It appears that `haskell.packages.ghc963.ormolu` succeeded on x86_64-linux and -darwin, which indicates that 9.6.3 is available.

It appears to be timing out for aarch64 (which is likely expected, given that ofborg will timeout with long builds, and ghc is a long build).

Also, in the future, I think you should be able to run ofborg yourself, just by giving a similar `@ofborg build ...` in a comment if you want to play around with it!

(_edit_: Oh, I just took a better look at the error message, and it appears you're right!  Only on aarch64-darwin, it is giving an error message that ghc-9.6.3 doesn't exist.  I have no idea why that would be happening.  Possibly ofborg is just completely busted on aarch64-darwin.)
