From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: Install shell completion files
Date: Sat, 04 Mar 2023 21:10:54 +0000
Message-ID: <219533.c1454880179@nixpkgs.nixlore.dev>
In-Reply-To: <219533@nixpkgs.nixlore.dev>
References: <219533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219533#issuecomment-1454880179
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly did you try? And with which shell?

I tried basically to add these two lines:
```
installShellCompletion --bash --name fzf.bash shell/completion.bash
installShellCompletion --zsh --name _fzf shell/completion.zsh
```
I tried building that into my nixos config, but completion did not work (I'm using bash). Have you checked whether this script actually does what you think it does on zsh? Since the comment of the fzf dev on my issue suggests the contrary. I did only *skim* both scripts but i noticed: the bash completion script defines a [`_fzf_opts_completion` function](https://github.com/junegunn/fzf/blob/master/shell/completion.bash#L65), while the zsh script doesn't. So: does sourcing `completion.zsh` result in working completion of options in zsh?
