From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Sun, 23 May 2021 13:52:18 +0000
Message-ID: <124019.rc637550206@nixpkgs.nixlore.dev>
In-Reply-To: <124019@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#discussion_r637550206
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unscd/remove-old-socket.diff b/pkgs/os-specific/linux/unscd/remove-old-socket.diff
> @@ -0,0 +1,133 @@
> [...]
> ++++ b/nscd.c
> +@@ -154,6 +154,10 @@ vda.linux@googlemail.com
> + 
> + #define DEBUG_BUILD 1
> + 
> ++#define NSCD_NUM_SOCKS   1
> ++static const char *const nscd_socks[] = {
> ++	"/var/run/nscd/socket",

`/var/run` is a symlink to `/run` these days. We shouldn't be using `/var/run` directly.
