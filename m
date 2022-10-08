From: "tartavull" <tartavull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit: PATH prepending shadows "system" hook binaries
Date: Sat, 08 Oct 2022 15:29:07 +0000
Message-ID: <185892.c1272342752@nixpkgs.nixlore.dev>
In-Reply-To: <185892@nixpkgs.nixlore.dev>
References: <185892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185892#issuecomment-1272342752
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @iwanb 

I was able to clone your repo and reproduced your problem.

If you look at "pre-commit"
`cat /nix/store/vbjb7f4782pyc64pqg9fx880hq0wj53g-python3.10-pre-commit-2.20.0/bin/pre-commit`
you will see that it is including all the runtime dependencies, which are necessary for pre-commit to run. These needs to be preprended to guarantee that the pre-commit uses what the person who packaged pre-commit intended to.


```
#! /nix/store/2ispfz80kmwrsvwndxkxs56irn86h43p-bash-5.1-p16/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/0q1cnb8m8454mj91hjjr42s0jznszy8z-python3.10-virtualenv-20.16.5/bin'':'/':'}
PATH='/nix/store/0q1cnb8m8454mj91hjjr42s0jznszy8z-python3.10-virtualenv-20.16.5/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/6scjy9g9gi1dklh6qyf1pzwpqp3s1j70-python3.10-nodeenv-1.7.0/bin'':'/':'}
PATH='/nix/store/6scjy9g9gi1dklh6qyf1pzwpqp3s1j70-python3.10-nodeenv-1.7.0/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/0102sd2mn3l1byc5p5a84f7f9xrizv95-python3.10-identify-2.5.5/bin'':'/':'}
PATH='/nix/store/0102sd2mn3l1byc5p5a84f7f9xrizv95-python3.10-identify-2.5.5/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/vbjb7f4782pyc64pqg9fx880hq0wj53g-python3.10-pre-commit-2.20.0/bin'':'/':'}
PATH='/nix/store/vbjb7f4782pyc64pqg9fx880hq0wj53g-python3.10-pre-commit-2.20.0/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/wyhbl43ycqn43d08v5fqj1j6ynf7nz73-python3-3.10.7/bin'':'/':'}
PATH='/nix/store/wyhbl43ycqn43d08v5fqj1j6ynf7nz73-python3-3.10.7/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/vbjb7f4782pyc64pqg9fx880hq0wj53g-python3.10-pre-commit-2.20.0/bin/.pre-commit-wrapped"  "$@"
```
