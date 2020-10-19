From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: use the absolute path of libXcursor.so.1
Date: Mon, 19 Oct 2020 13:21:48 +0000
Message-ID: <101064.c712152484@nixpkgs.nixlore.dev>
In-Reply-To: <101064@nixpkgs.nixlore.dev>
References: <101064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101064#issuecomment-712152484
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I haven't looked at the overlay but as is `libX11` doesn't evaluate on this branch:

```
$ nix-instantiate -A xorg.libX11                                                                                                                                    
error: --- EvalError ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-instantiate
at: (18:19) in file: /nix/store/nvmqjsr9nh3vy7w2p6bqqmrjs17q5dfc-nix-3.0pre20200829_f156513/share/nix/corepkgs/derivation.nix

    17|       value = commonAttrs // {
    18|         outPath = builtins.getAttr outputName strict;
      |                   ^
    19|         drvPath = strict.drvPath;

infinite recursion encountered
(use '--show-trace' to show detailed location information)
```
(presumably due to the cycle) and [ofborg seems to agree](https://gist.github.com/GrahamcOfBorg/b348bebf549ffa0be68c2e03ed0073e2).
