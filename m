From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radianWrapper: Explicitly set R_HOME and always have R in buildInputs
Date: Thu, 20 Apr 2023 05:35:08 +0000
Message-ID: <226447.c1515740286@nixpkgs.nixlore.dev>
In-Reply-To: <226447@nixpkgs.nixlore.dev>
References: <226447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226447#issuecomment-1515740286
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem doesn't seem to be resolved by this patch:
>
> ```
> ❯ nix shell -f . radianWrapper -c radian
> Traceback (most recent call last):
>   File "/nix/store/1jg72wki1ajjrg5pgllxayiiz4ibzwpy-python3.10-radian-0.6.4/bin/.radian-wrapped", line 9, in <module>
>     sys.exit(main())
>   File "/nix/store/1jg72wki1ajjrg5pgllxayiiz4ibzwpy-python3.10-radian-0.6.4/lib/python3.10/site-packages/radian/app.py", line 52, in main
>     r_home = Rhome()
>   File "/nix/store/hzr9wissj81ji3czdl8vzxcq0ia3mhzr-python3.10-rchitect-0.3.40/lib/python3.10/site-packages/rchitect/utils.py", line 85, in Rhome
>     raise RuntimeError("Cannot determine R HOME.")
> RuntimeError: Cannot determine R HOME.
> ```
This is quite strange because in my experience, this problem occurs very randomly after `radianWrapper` has been built. It would always go away for me whenever I would set `wrapR = true` or have `R` in my path. No matter. I'll export `RHOME` directly in the wrapper.

Re: the unifying wrappers thing, maybe just create a standard `RFrontends` wrapper and give it various toggles for standard R, Rstudio and radian? It would be a breaking change, but might be easier to maintain given the multiple frontends we seem to have.
