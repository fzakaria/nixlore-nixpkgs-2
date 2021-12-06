From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.cryptsetup: fix build
Date: Mon, 06 Dec 2021 09:35:49 +0000
Message-ID: <148948.rc762837655@nixpkgs.nixlore.dev>
In-Reply-To: <148948.patch.3b16fd4ebf92@nixpkgs.nixlore.dev>
References: <148948@nixpkgs.nixlore.dev> <148948.patch.3b16fd4ebf92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148948#discussion_r762837655
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/no-shared.diff b/pkgs/os-specific/linux/lvm2/no-shared.diff
> @@ -0,0 +1,33 @@
> [...]
> + 
> + all: $(SUBDIRS) $(TARGETS)
> + 
> +@@ -471,7 +471,6 @@ DEFS+=-D_FILE_OFFSET_BITS=64
> + 
> + ifneq (,$(LIB_SHARED))
> + 
> +-TARGETS += $(LIB_SHARED).$(LIB_VERSION)

Should the makefile not skip this part if `ifneq (,$(LIB_SHARED))` is not true?
