From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Tue, 05 Oct 2021 15:04:15 +0000
Message-ID: <111194.rc722335903@nixpkgs.nixlore.dev>
In-Reply-To: <111194.rc714116737@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev> <111194.rc714116737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#discussion_r722335903
X-GitHub-Login: edolstra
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

I'm just following the surrounding code here, didn't want to deviate from the coding style.
