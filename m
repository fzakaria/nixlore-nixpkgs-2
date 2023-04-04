From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Tue, 04 Apr 2023 17:23:21 +0000
Message-ID: <218870.c1496337168@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1496337168
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try like this:

```
kpg@e6330:~/scratch/nixpkgs (lisp2) 
$ nix repl
Welcome to Nix 2.11.1. Type :? for help.

nix-repl> :l .
Added 18655 variables.

nix-repl> sbcl2 = sbcl.overrideAttrs (oa: { version = "6.6.6"; }) 

nix-repl> sbcl3 = wrapLisp { pkg = sbcl2; faslExt = "fasl"; }     

nix-repl> sbcl3.withPackages (ps: [ ps.alexandria ])
«derivation /nix/store/mpvhd9cbrmg903hgk8ba29ph97i5lip5-sbcl-with-packages.drv»
```
