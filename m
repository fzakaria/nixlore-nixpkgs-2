From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Wed, 22 Sep 2021 16:31:56 +0000
Message-ID: <111194.rc714117621@nixpkgs.nixlore.dev>
In-Reply-To: <111194.rc714116737@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev> <111194.rc714116737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#discussion_r714117621
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/nss-path.patch b/pkgs/development/libraries/glibc/nss-path.patch
> @@ -0,0 +1,50 @@
> [...]
> ++	      const char *end = __strchrnul(pos, ':');
> ++	      if (pos != end)
> ++		{
> ++		  char shlib_path[1024];
> ++		  size_t shlib_pathlen = (end - pos) + 1 + strlen (shlib_name) + 1;
> ++		  if (shlib_pathlen < sizeof(shlib_path))
> ++		    {
> ++		      __stpcpy (__stpcpy (__stpncpy (shlib_path, pos, end - pos), "/"), shlib_name);

Alternative would be good old `snprintf`...
