From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cln: fix darwin build"
Date: Sun, 17 Apr 2022 13:27:31 +0000
Message-ID: <168810.c1100875361@nixpkgs.nixlore.dev>
In-Reply-To: <168810@nixpkgs.nixlore.dev>
References: <168810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168810#issuecomment-1100875361
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLN doesn't build at the moment so I'm going to merge this.  And I don't see how the build from the git checkout could have ever worked on darwin, so merging the PR shouldn't be a regression.  (In fact, the darwin build didn't do anything at all: https://hydra.nixos.org/build/173811475/log)

> I wonder what the differences are between the tarball and the git checkout?

The git checkout doesn't contain files generated with autoconf/etc.  Unfortunately this is not trivial to fix (i.e., `autoreconfHook` doesn't work) because CLN uses a very bespoke `autogen.sh` script that downloads files using `wget` into non-standard directories...
