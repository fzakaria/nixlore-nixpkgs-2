From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: patch to force single-threaded mode if reproducibility is desired
Date: Sun, 14 May 2023 03:46:38 +0000
Message-ID: <231768.rc1193069156@nixpkgs.nixlore.dev>
In-Reply-To: <231768.patch.e1daacf987d6@nixpkgs.nixlore.dev>
References: <231768@nixpkgs.nixlore.dev> <231768.patch.e1daacf987d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231768#discussion_r1193069156
X-GitHub-Login: martinetd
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

that's stronger than default: you literally ignore any attempt at setting -j or -jX if SOURCE_DATE_EPOCH is set, this comment is misleading.
