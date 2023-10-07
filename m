From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcd: init at 0.15.2
Date: Sat, 07 Oct 2023 20:48:54 +0000
Message-ID: <259612.rc1349572815@nixpkgs.nixlore.dev>
In-Reply-To: <259612.patch.8f68d9c95d11@nixpkgs.nixlore.dev>
References: <259612@nixpkgs.nixlore.dev> <259612.patch.8f68d9c95d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259612#discussion_r1349572815
X-GitHub-Login: alyssais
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

The target doesn't have any dependencies, so why do we need to remove it?  Won't make consider it up to date because of the one in `postConfigure`, and then not bother running this?  Is it marked as PHONY somewhere?
