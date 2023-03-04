From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: Install shell completion files
Date: Sat, 04 Mar 2023 18:34:34 +0000
Message-ID: <219533.c1454834826@nixpkgs.nixlore.dev>
In-Reply-To: <219533@nixpkgs.nixlore.dev>
References: <219533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219533#issuecomment-1454834826
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fzf's shell completion is *special*. Normally, shell completion files are scripts which contain some shell-specific code, to make the shell offer context-sensitive tab completion of the arguments for the given command.

Fzf's completion script is different. While it contains code offering said features, it also contains code to make fzf the mechanism to select from tab-completion options for *other programs*. I tried what you did some time ago, and if i recall currently, it didn't work. I had to manually source the completion file to get completion for fzf, which also results in using fzf as a picker. (As for why it didn't work at all, i blame NixOS's way of installing completion, but i haven't looked into it). 

However, using fzf for selecting completions for other programs is something not everyone wants to do esspeccially since it interferes with the normal completion mechanisms.

See: [fzf's examples for fuzzy completion](https://github.com/junegunn/fzf#fuzzy-completion-for-bash-and-zsh), as well as [my issue complainig about it, which resulted in the dev announcing to eventually remove "normal tab completion"](https://github.com/junegunn/fzf/issues/3033)

That's why i went for implementing completion as a module. I think it's the better way (Maybe the best way would be to split up "normal completion" and "fuzzy completion for other programs", in a nixos-specific patch if the dev doesn't want to.). If you agree to this reasoning, just close this PR. If you still think it's a good idea to enable fuzzy completion for all programs by default, write something to convince me.
