From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mrustc: 0.9 -> 0.10
Date: Thu, 06 Apr 2023 09:35:43 +0000
Message-ID: <224970.rc1159539604@nixpkgs.nixlore.dev>
In-Reply-To: <224970.patch.9faa070404d7@nixpkgs.nixlore.dev>
References: <224970@nixpkgs.nixlore.dev> <224970.patch.9faa070404d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224970#discussion_r1159539604
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch b/pkgs/development/compilers/mrustc/patches/0001-dont-download-rustc.patch
> @@ -0,0 +1,11 @@
> +--- a/minicargo.mk	2023-04-06 08:26:18.408817572 +0200
> ++++ b/minicargo.mk	2023-04-06 08:27:11.553536996 +0200
> +@@ -176,7 +176,7 @@
> + 	@echo [CURL] $@
> + 	@rm -f $@
> + 	@curl -sS https://static.rust-lang.org/dist/$@ -o $@
> +-$(RUSTC_SRC_DL): $(RUSTC_SRC_TARBALL) rustc-$(RUSTC_VERSION)-src.patch
> ++$(RUSTC_SRC_DL): rustc-$(RUSTC_VERSION)-src.patch

I don't get why this changes anything. The `$(RUSTC_SRC_DL)` file already exists, but for some reason Make wants to rebuild this target when it has `$(RUSTC_SRC_TARBALL)` as a dependency.
