From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 13:06:34 +0000
Message-ID: <98813.c699493395@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699493395
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Sep 26, 2020, 08:28 Daniël de Kok <notifications@github.com> wrote:

> *@danieldk* commented on this pull request.
> ------------------------------
>
> In pkgs/build-support/rust/default.nix
> <https://github.com/NixOS/nixpkgs/pull/98813#discussion_r495452026>:
>
> > +  releaseDirPrefix = if impureCacheDir == null
> +    then "target"
> +    else
> +      assert
> +        stdenv.lib.assertMsg (stdenv.lib.hasPrefix "/" impureCacheDir)
> +        "impureCacheDir must be an absolute path.";
> +      impureCacheDir;
>
> Maybe impureCacheDir could just be renamed cacheDir with the default set
> to "target"? Then this absolute path check is not necessary.
>
That could be done.

> ...because then the derivation does not encourage impure use
>
I'm not sure. This just sounds like hiding the true purpose because I can't
think another reason to set the cache directory.

One possible alternative would be allow passing in the cache directory
manually and provide the resulting cache directory as a separate output.
This is weirder to use and technically pure. However I decided against this
solution as it didn't seem to add any real value other than working without
sandboxing.

>
