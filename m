From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium in container `Fontconfig error: Cannot load default config file: No such file: (null)`
Date: Sun, 15 Jan 2023 21:48:01 +0000
Message-ID: <176081.c1383261374@nixpkgs.nixlore.dev>
In-Reply-To: <176081@nixpkgs.nixlore.dev>
References: <176081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176081#issuecomment-1383261374
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say that is expected. Fontconfig requires `/etc/fonts/fonts.conf` to exist so if you want to run GUI apps in a container, you will need to create the file or use the environment variable workaround.
> 
> Though I guess it might make sense to patch fontconfig as follows to allow it working in environments where fontconfig is not installed globally:
> 
> ```diff
> --- a/src/Makefile.am
> +++ b/src/Makefile.am
> @@ -80,6 +80,7 @@ AM_CPPFLAGS = 						\
>  	$(WARN_CFLAGS)					\
>  	-DFC_CACHEDIR='"$(FC_CACHEDIR)"'                \
>  	-DCONFIGDIR='"$(CONFIGDIR)"'			\
> +	-DFALLBACK_FONTCONFIG_PATH='"$(prefix)/etc/fonts"'\
>  	-DFONTCONFIG_PATH='"$(BASECONFIGDIR)"'		\
>  	-DFC_TEMPLATEDIR='"$(TEMPLATEDIR)"'
>  LDADD  = $(LIBINTL)
> --- a/src/fccfg.c
> +++ b/src/fccfg.c
> @@ -2439,7 +2439,7 @@ FcConfigGetPath (void)
>      int	    npath;
>      int	    i;
>  
> -    npath = 2;	/* default dir + null */
> +    npath = 3;	/* default dir + fallback dir + null */
>      env = (FcChar8 *) getenv ("FONTCONFIG_PATH");
>      if (env)
>      {
> @@ -2491,6 +2491,14 @@ FcConfigGetPath (void)
>      if (!path[i])
>  	goto bail1;
>      strcpy ((char *) path[i], (const char *) dir);
> +
> +    // Fallback for Nixpkgs.
> +    dir = (FcChar8 *) FALLBACK_FONTCONFIG_PATH;
> +    path[i] = malloc (strlen ((char *) dir) + 1);
> +    if (!path[i])
> +        goto bail1;
> +    strcpy ((char *) path[i], (const char *) dir);
> +
>      return path;
>  
>  bail1:
> ```

Can we please merge this? I just spent too many hours until I figured out why my application that depends on fontconfig via chromedriver did not work.
