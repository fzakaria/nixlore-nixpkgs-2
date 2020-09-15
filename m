From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ipython: 7.17 -> 7.16.1 (downgrade on Python 3.6 for compatibility)
Date: Tue, 15 Sep 2020 20:19:55 +0000
Message-ID: <98024.rc488948972@nixpkgs.nixlore.dev>
In-Reply-To: <98024.rc488943367@nixpkgs.nixlore.dev>
References: <98024@nixpkgs.nixlore.dev> <98024.rc488943367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98024#discussion_r488948972
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2908,6 +2908,8 @@ in {
>  
>    ipython = if isPy27 then
>      callPackage ../development/python-modules/ipython/5.nix { }
> +  else if isPy36 then
> +    callPackage ../development/python-modules/ipython/7.16.nix { }

I had the same concern, so I tested it by building `ipython` for Python 2.7, 3.6, and 3.7:

```
nix-repl> :b python27Packages.ipython 

this derivation produced the following outputs:
  out -> /nix/store/2ihnjhkzr2mj1in0l6wkm21xar4pvc2c-python2.7-ipython-5.8.0

nix-repl> :b python36Packages.ipython 

this derivation produced the following outputs:
  out -> /nix/store/a0i7j61c7vd33kwbkbg5jwqnla1qx0zm-python3.6-ipython-7.16.1

nix-repl> :b python37Packages.ipython 

this derivation produced the following outputs:
  out -> /nix/store/qdb4fjicn2xhp8f6d3brg33n45zfm7lx-python3.7-ipython-7.17.0
```

You can see from the pathnames that the correct `ipython` version numbers are getting selected for each Python version.
