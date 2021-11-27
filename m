From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: move overriden stdenv in closure
Date: Sat, 27 Nov 2021 12:38:13 +0000
Message-ID: <147544.c980576838@nixpkgs.nixlore.dev>
In-Reply-To: <147544@nixpkgs.nixlore.dev>
References: <147544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147544#issuecomment-980576838
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> actually, with the above setup firefox fails, but emacs does not:
>
> ```
> env NIX_PATH=nixpkgs=$HOME/Code/nix/nixpkgs nix-build --show-trace -E 'with import<nixpkgs> {}; enableDebugging pkgs.firefox'
> error: 'wrapper' at /home/rski/Code/nix/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix:23:5 called with unexpected argument 'stdenv'
> 
>        at /home/rski/Code/nix/nixpkgs/lib/customisation.nix:69:16:
> 
>            68|     let
>            69|       result = f origArgs;
>              |                ^
>            70|
> 
>        … while evaluating 'makeOverridable'
> 
>        at /home/rski/Code/nix/nixpkgs/lib/customisation.nix:67:24:
> 
>            66|   */
>            67|   makeOverridable = f: origArgs:
>              |                        ^
>            68|     let
> 
>        … from call site
> 
>        at /home/rski/Code/nix/nixpkgs/lib/customisation.nix:77:41:
> 
>            76|       # Re-call the function but with different arguments
>            77|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
>              |                                         ^
>            78|       # Change the result of the function call by applying g to it
> 
>        … while evaluating anonymous lambda
> 
>        at /home/rski/Code/nix/nixpkgs/lib/customisation.nix:77:32:
> 
>            76|       # Re-call the function but with different arguments
>            77|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
>              |                                ^
>            78|       # Change the result of the function call by applying g to it
> 
>        … from call site
> 
>        at /home/rski/Code/nix/nixpkgs/pkgs/top-level/all-packages.nix:762:26:
> 
>           761|   # intended to be used like nix-build -E 'with import <nixpkgs> {}; enableDebugging fooPackage'
>           762|   enableDebugging = pkg: pkg.override { stdenv = stdenvAdapters.keepDebugInfo pkg.stdenv; };
>              |                          ^
>           763|
> 
>        … while evaluating 'enableDebugging'
> 
>        at /home/rski/Code/nix/nixpkgs/pkgs/top-level/all-packages.nix:762:21:
> 
>           761|   # intended to be used like nix-build -E 'with import <nixpkgs> {}; enableDebugging fooPackage'
>           762|   enableDebugging = pkg: pkg.override { stdenv = stdenvAdapters.keepDebugInfo pkg.stdenv; };
>              |                     ^
>           763|
> 
>        … from call site
> 
>        at «string»:1:26:
> 
>             1| with import<nixpkgs> {}; enableDebugging pkgs.firefox
>             ```
> ```

That does get fixed by adding "..." to wrapper in firefox, alas I am not sure why it was broken in the first place. 
(that also probably does not apply overridden stdenv somewhere, from that point it is fixable)
