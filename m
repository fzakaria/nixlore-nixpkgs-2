From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: use proper z3 version and build .checked files
Date: Tue, 07 Feb 2023 16:38:54 +0000
Message-ID: <210627.r1287484788@nixpkgs.nixlore.dev>
In-Reply-To: <210627@nixpkgs.nixlore.dev>
References: <210627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210627#pullrequestreview-1287484788
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Worked for me after rebase too:

```
$ nix-shell -p fstar -I nixpkgs=https://github.com/wizeman/nixpkgs/archive/refs/heads/u/fix-fstar.zip --pure

[nix-shell:~/prj/FStarHelloWorld]$ fstar.exe --version
F* 2023.02.01~dev
platform=Linux_x86_64
compiler=OCaml 4.14.0
date=unset 
commit=v2023.02.01

[nix-shell:~/prj/FStarHelloWorld]$ fstar.exe Welcome.fst 
Verified module: Welcome
All verification conditions discharged successfully
```

(btw, unrelated, but does anybody use `fstar.exe --lsp` as language server? it doesn't give me any interaction, so if you have some tips, please share :sweat_smile: )

Reviewed-by: WhiteBlackGoose <WhiteBlackGoose@users.noreply.github.com>
