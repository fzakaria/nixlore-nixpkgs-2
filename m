From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macdylibbundler: Should propagate dependency on otool
Date: Mon, 09 Nov 2020 07:58:37 +0000
Message-ID: <103163.rc519613571@nixpkgs.nixlore.dev>
In-Reply-To: <103163.rc519484116@nixpkgs.nixlore.dev>
References: <103163@nixpkgs.nixlore.dev> <103163.rc519484116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103163#discussion_r519613571
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/macdylibbundler/default.nix b/pkgs/development/tools/misc/macdylibbundler/default.nix
> @@ -11,6 +11,9 @@ stdenv.mkDerivation {
>      sha256 = "149p3dcnap4hs3nhq5rfvr3m70rrb5hbr5xkj1h0gsfp0d7gvxnj";
>    };
>  
> +  # at run-time, macdylibbundler wants otool to be on the PATH
> +  propagatedBuildInputs = [ cctools ];

I guess, yes.

A more complex test is making sure you don’t have `otools` on your path yourself, and then running it some binary ((could it be itself, I guess), i.e.
```
dylibbundler -b -x $(which dylibbundler) -d /tmp/foo
```
and see if it complains about missing `otool` or if it successfully copied stuff to `/tmp/foo`.
