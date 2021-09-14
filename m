From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Tue, 14 Sep 2021 16:36:43 +0000
Message-ID: <137601.c919320170@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-919320170
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the patch I'm playing with.
> It does something very similar to **LOCALE_ARCHIVE** by supporting an environment variable.
>
> ```diff
> diff --git a/nss/nss_files/files-XXX.c b/nss/nss_files/files-XXX.c
> index 1db9e46127..038c768e90 100644
> --- a/nss/nss_files/files-XXX.c
> +++ b/nss/nss_files/files-XXX.c
> @@ -40,6 +40,7 @@
>  #define ENTNAME_r	CONCAT(ENTNAME,_r)
>  
>  #define DATAFILE	"/etc/" DATABASE
> +#define NIX_DATAFILE "NIX_etc_" DATABASE
>  
>  #ifdef NEED_H_ERRNO
>  # include <netdb.h>
> @@ -75,10 +76,21 @@ internal_setent (FILE **stream)
>  
>    if (*stream == NULL)
>      {
> -      *stream = __nss_files_fopen (DATAFILE);
>  
> +      char *file = DATAFILE;
> +
> +      // use the Nix environment vaiable such as `NIX_etc_protocols`
> +      char *path = getenv (NIX_DATAFILE);
> +
> +      // if the environment variable is set, then read from the /nix/store entry instead
> +      if (path) {

You should also handle the empty string case -> `if (path && path[0]) {`
>```
> +        file = path;
> +      }
> +
> +      *stream = __nss_files_fopen (file);
>```

If this fails we should fall back to using the system global files.

>```
> +
>        if (*stream == NULL)
> -	status = errno == EAGAIN ? NSS_STATUS_TRYAGAIN : NSS_STATUS_UNAVAIL;
> +	      status = errno == EAGAIN ? NSS_STATUS_TRYAGAIN : NSS_STATUS_UNAVAIL;
>      }
>    else
>      rewind (*stream);
> ```
