From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: git-promp.sh is not sourced
Date: Wed, 02 Nov 2022 04:41:20 +0000
Message-ID: <199046.c1299558857@nixpkgs.nixlore.dev>
In-Reply-To: <199046@nixpkgs.nixlore.dev>
References: <199046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199046#issuecomment-1299558857
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a maintainer or expert, but I read your linked Discourse thread and your ticket because it sounded interesting. Great analysis and writeup.

My interpretation is that `git-prompt.sh` was never intended to be sourced automatically when completions are enabled, for two reasons. First, inside of `git-prompt.sh`:
```
# To enable:
#
#    1) Copy this file to somewhere (e.g. ~/.git-prompt.sh).
#    2) Add the following line to your .bashrc/.zshrc:
#        source ~/.git-prompt.sh
```
which is an instruction to source it explicitly. Second, the [initial commit message](https://github.com/git/git/commit/af31a456b4cd38f2630ed8e556e23954f806a3cc) for `git-prompt.sh` says:
```
bash-completion 1.90 shipped with support to load completions
dynamically[1], which means the git completion script wouldn't be loaded
until the user types 'git <tab>'--this creates a problem to people using
__git_ps1(); that function won't be available when the shell is first
created.

For now distributions have workarounded this issue by moving the git
completion to the "compatdir"[2]; this of course is not ideal.

The solution, proposed by Kerrick Staley[3], is to split the git script
in two; the part that deals with __git_ps1() in one (i.e.
git-prompt.sh), and everything else in another (i.e.
git-completion.bash).

Another benefit of this is that zsh user that are not interested in the
bash completion can use it for their prompts, which has been tried
before[4].
```
which leads me to believe that `git-prompt.sh` was created so that it can be used independently from bash completion. Prior to its creation, it might have been available automatically as a consequence of completion scripts being loaded eagerly, but that was accidental.
