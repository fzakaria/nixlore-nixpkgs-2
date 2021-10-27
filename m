From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coreutils: Disable SEEK_HOLE due to corruption
Date: Wed, 27 Oct 2021 20:04:08 +0000
Message-ID: <143097.rc737804392@nixpkgs.nixlore.dev>
In-Reply-To: <143097.rc737740068@nixpkgs.nixlore.dev>
References: <143097@nixpkgs.nixlore.dev> <143097.rc737740068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143097#discussion_r737804392
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/disable-seek-hole.patch b/pkgs/tools/misc/coreutils/disable-seek-hole.patch
> @@ -0,0 +1,43 @@
> [...]
> +index cb9018f93..2a4ccc061 100644
> +--- a/src/copy.c
> ++++ b/src/copy.c
> +@@ -502,7 +502,7 @@ write_zeros (int fd, off_t n_bytes)
> +   return true;
> + }
> +
> +-#ifdef SEEK_HOLE

But why? It will lead to the exact same result but require me to redo the patch, amend the commit, and retest it for no benefit at all
