From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/documentation: avoid copying nixpkgs subpaths"
Date: Wed, 05 Jan 2022 12:09:12 +0000
Message-ID: <153592.c1005630910@nixpkgs.nixlore.dev>
In-Reply-To: <153592@nixpkgs.nixlore.dev>
References: <153592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153592#issuecomment-1005630910
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix repl` has a bug. Will test on master and write a nix issue.

```
$ nix repl --option pure-eval true
Welcome to Nix 2.4. Type :? for help.

nix-repl> builtins.storePath /nix/store/90y23lrznwmkdnczk1dzdsq4m35zj8ww-bash-interactive-5.1-p8/bin/bash
"/nix/store/90y23lrznwmkdnczk1dzdsq4m35zj8ww-bash-interactive-5.1-p8/bin/bash"


$ nix-instantiate --option pure-eval true --expr --eval 'builtins.storePath /nix/store/90y23lrznwmkdnczk1dzdsq4m35zj8ww-bash-interactive-5.1-p8/bin/bash'
error: 'builtins.storePath' is not allowed in pure evaluation mode

       at «string»:1:1:

            1| builtins.storePath /nix/store/90y23lrznwmkdnczk1dzdsq4m35zj8ww-bash-interactive-5.1-p8/bin/bash
             | ^
```
