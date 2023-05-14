From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: patch to force single-threaded mode if reproducibility is desired
Date: Sun, 14 May 2023 03:51:49 +0000
Message-ID: <231768.rc1193069528@nixpkgs.nixlore.dev>
In-Reply-To: <231768.rc1193069156@nixpkgs.nixlore.dev>
References: <231768@nixpkgs.nixlore.dev> <231768.rc1193069156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231768#discussion_r1193069528
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pahole/threading-reproducibility.patch b/pkgs/development/tools/misc/pahole/threading-reproducibility.patch
> @@ -0,0 +1,18 @@
> [...]
> ++++ b/pahole.c
> +@@ -1687,8 +1687,11 @@ static error_t pahole__options_parser(int key, char *arg,
> + 		  class_name = arg;			break;
> + 	case 'j':
> + #if _ELFUTILS_PREREQ(0, 178)
> +-		  conf_load.nr_jobs = arg ? atoi(arg) :
> +-					    sysconf(_SC_NPROCESSORS_ONLN) * 1.1;
> ++		  // Default to 1 thread if reproducibility is desirable.

> pahole already defaults to single thread

That doesn't match my testing, so I wonder if something upstream in Linux is passing a -j flag. Or I got unlucky with my testing... Let me double check all that.
