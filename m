From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Python3Full OpenAI module
Date: Fri, 14 Jul 2023 11:06:56 +0000
Message-ID: <243294.c1635699916@nixpkgs.nixlore.dev>
In-Reply-To: <243294@nixpkgs.nixlore.dev>
References: <243294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243294#issuecomment-1635699916
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings !

Thank you for your report

unfortunately I can not reproduce the issue

here is what i tried
```
git status
On branch nixos-23.05
Your branch is up to date with 'origin/nixos-23.05'.

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   pkgs/development/python-modules/apache-beam/default.nix

no changes added to commit (use "git add" and/or "git commit -a")

[kirillvr@osaka:~/nixpkgs]$ nix repl 
Welcome to Nix 2.15.1. Type :? for help.

nix-repl> :l
Added 19190 variables.

nix-repl> (pkgs.python3Full.withPackages(ps: with ps; [ pydub pygame pyautogui openai ]))
«derivation /nix/store/ngccygd5a2pqbsxhp400dxmrdmsxw7mj-python3-3.10.12-env.drv»

nix-repl> :b (pkgs.python3Full.withPackages(ps: with ps; [ pydub pygame pyautogui openai ]))

This derivation produced the following outputs:
  out -> /nix/store/3sb4w9342p69iljn5a9mqmzb25m1ds9k-python3-3.10.12-env

nix-repl> 

[kirillvr@osaka:~/nixpkgs]$ ./result/
bin/         lib/         nix-support/ 

[kirillvr@osaka:~/nixpkgs]$ ./result/bin/
openai           .openai-wrapped  

[kirillvr@osaka:~/nixpkgs]$ ./result/bin/openai --help
usage: openai [-h] [-V] [-v] [-b API_BASE] [-k API_KEY] [-p PROXY [PROXY ...]] [-o ORGANIZATION] {api,tools,wandb} ...

positional arguments:
  {api,tools,wandb}
    api                 Direct API calls
    tools               Client side tools for convenience
    wandb               Logging with Weights & Biases

options:
  -h, --help            show this help message and exit
  -V, --version         show program's version number and exit
  -v, --verbose         Set verbosity.
  -b API_BASE, --api-base API_BASE
                        What API base url to use.
  -k API_KEY, --api-key API_KEY
                        What API key to use.
  -p PROXY [PROXY ...], --proxy PROXY [PROXY ...]
                        What proxy to use.
  -o ORGANIZATION, --organization ORGANIZATION
                        Which organization to run as (will use your default organization if not specified)
```
I think the steps to reproduce that you have provided are adequate, however I since I am not sure what to try, do you mind cloning nixpkgs repo and following steps I've tried ?
