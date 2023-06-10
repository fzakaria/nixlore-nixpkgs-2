From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.system_cmds: fix build with clang 16
Date: Sat, 10 Jun 2023 19:11:47 +0000
Message-ID: <235487.rc1225528841@nixpkgs.nixlore.dev>
In-Reply-To: <235487.patch.cd4ab1d9fd9f@nixpkgs.nixlore.dev>
References: <235487@nixpkgs.nixlore.dev> <235487.patch.cd4ab1d9fd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235487#discussion_r1225528841
X-GitHub-Login: toonn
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

I can't figure out why this rename? Apple's `util.h` doesn't seem to define either version.
