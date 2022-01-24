From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: fix cross compilation
Date: Mon, 24 Jan 2022 00:39:33 +0000
Message-ID: <156302.rc790356213@nixpkgs.nixlore.dev>
In-Reply-To: <156302.rc790290971@nixpkgs.nixlore.dev>
References: <156302@nixpkgs.nixlore.dev> <156302.rc790290971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156302#discussion_r790356213
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/judy/cross.patch b/pkgs/development/libraries/judy/cross.patch
> @@ -0,0 +1,22 @@
> [...]
> +--- a/src/JudyL/Makefile.am
> ++++ b/src/JudyL/Makefile.am
> +@@ -18,7 +18,7 @@
> + libinline_la_CFLAGS = $(AM_CFLAGS) -DJUDYGETINLINE
> + 
> + JudyLTables.c: JudyLTablesGen.c
> +-	$(CC) $(INCLUDES) $(AM_CFLAGS) @CFLAGS@ -o JudyLTablesGen JudyLTablesGen.c; ./JudyLTablesGen 
> ++	$(CC_FOR_BUILD) $(INCLUDES) $(AM_CFLAGS) @CFLAGS@ -o JudyLTablesGen JudyLTablesGen.c; ./JudyLTablesGen

judy hasn't released a new version since 2009, this patch should be relevant for a long time.
