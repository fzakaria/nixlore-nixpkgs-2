From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lisp-module's build-asdf-system's flags attribute is ignored.
Date: Wed, 24 May 2023 12:49:28 +0000
Message-ID: <233465.c1561083388@nixpkgs.nixlore.dev>
In-Reply-To: <233465@nixpkgs.nixlore.dev>
References: <233465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233465#issuecomment-1561083388
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's the correct behavior. The right place to use `flags` is from `wrapLisp`.
> 
> For example:
> 
> ```nix
> let
>   sbcl' = wrapLisp {
>     pkg = sbcl;
>     faslExt = "fasl";
>     flags = [ "--dynamic-space-size" "4096" ];
>   };
> in sbcl'.pkgs.nyxt
> ```
> 
> Sorry, it wasn't so clear in the manual. Please let me know if it's clearer like this, or if you would word it differently: https://github.com/NixOS/nixpkgs/pull/233672/files

I see, I didn't fully understand the lisp-modules architecture, thank you very much for the response and the example, the extra documentation is greatly appreciated and listing those attributes as private helps a lot :bow:

To package nyxt then, what would be the best way to do it for nixpkgs? Would it to use `wrapLisp` within nyxt's `default.nix` like so:
```nix
...
let
  sbcl' = wrapLisp {
    pkg = sbcl;
    faslExt = "fasl";
    flags = ["--dynamic-space-size" "2048"];
  };
in
stdenv.mkDerivation rec {
  pname = "nyxt";
  inherit (sbcl'.pkgs.nyxt) version;

  src = sbcl'.pkgs.nyxt;
...
```
or to set the `--dynamic-space-size` flag globally for sbcl?
Thanks again for your work on the cl architecture for nixpkgs :-)
