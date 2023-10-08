From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcd: init at 0.15.2
Date: Sun, 08 Oct 2023 01:24:07 +0000
Message-ID: <259612.rc1349605904@nixpkgs.nixlore.dev>
In-Reply-To: <259612.rc1349572815@nixpkgs.nixlore.dev>
References: <259612@nixpkgs.nixlore.dev> <259612.rc1349572815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259612#discussion_r1349605904
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/dcd/makefile.diff b/pkgs/development/tools/language-servers/dcd/makefile.diff
> @@ -0,0 +1,14 @@
> [...]
> + DPARSE_DIR := libdparse
> + DSYMBOL_DIR := dsymbol
> + 
> +-SHELL:=/bin/bash
> + 
> + githash:
> +-	@mkdir -p bin
> +-	git describe --tags > bin/githash.txt

It gets run as it's a dependency of `ldcserver` and `ldcclient` which are dependencies of `ldc`. I'll just remove it as a dependency of those targets instead.
