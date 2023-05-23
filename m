From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lisp-module's build-asdf-system's flags attribute is ignored.
Date: Tue, 23 May 2023 20:34:21 +0000
Message-ID: <233465.c1560088705@nixpkgs.nixlore.dev>
In-Reply-To: <233465@nixpkgs.nixlore.dev>
References: <233465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233465#issuecomment-1560088705
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the correct behavior. The right place to use `flags` is from `wrapLisp`. 

For example:

```nix
let
  sbcl' = wrapLisp {
    pkg = sbcl;
    faslExt = "fasl";
    flags = [ "--dynamic-space-size" "4096" ];
  };
in sbcl'.pkgs.nyxt
```

Sorry, it wasn't so clear in the manual. Please let me know if it's clearer like this, or if you would word it differently: https://github.com/NixOS/nixpkgs/pull/233672/files
