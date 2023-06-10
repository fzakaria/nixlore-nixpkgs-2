From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.system_cmds: fix build with clang 16
Date: Sat, 10 Jun 2023 21:03:49 +0000
Message-ID: <235487.rc1225584364@nixpkgs.nixlore.dev>
In-Reply-To: <235487.rc1225528841@nixpkgs.nixlore.dev>
References: <235487@nixpkgs.nixlore.dev> <235487.rc1225528841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235487#discussion_r1225584364
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/fix-implicit-declarations.patch b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/fix-implicit-declarations.patch
> @@ -0,0 +1,48 @@
> [...]
> +
> + #ifdef __APPLE__
> +@@ -152,7 +153,7 @@
> + static void	putpad(const char *);
> + static void	puts(const char *);
> + static void	timeoverrun(int);
> +-static char	*getline(int);
> ++static char	*get_line(int);

`<util.h>` includes `<stdio.h>`, which defines `getline`.
