From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: enable function subdirs
Date: Thu, 30 Nov 2023 19:07:20 +0000
Message-ID: <242678.c1834390111@nixpkgs.nixlore.dev>
In-Reply-To: <242678@nixpkgs.nixlore.dev>
References: <242678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242678#issuecomment-1834390111
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I'm not completely sure this is the PR that did it, but I've been struggling with very slow Zsh startup times since upgrading to NixOS 23.11 (20 seconds of wait time to open a new shell).

Apparently Zsh globs are quite slow for `/nix/store` paths (probably depends on the size of /nix/store):

```bash
# slower
echo /nix/store/nbjzgh14ss0bb8ldyvj8vkblh7cyda1m-zsh-5.9/share/zsh/5.9/functions/*
# faster
echo /run/current-system/sw/share/zsh/5.9/functions/*
```

and those kind of globs are used in a number of default Zsh scripts, such as [here](https://github.com/zsh-users/zsh/blob/9f57ca4ac8ae071727b1d77cbb8c4c0d893b9099/Completion/compaudit#L62) and [here](https://github.com/zsh-users/zsh/blob/02a99863b0f9243479cdf9aae220c91cd8facae6/Functions/VCS_Info/vcs_info_setsys#L14), mentioning fpath.

My guess is that enabling function subdirs changed the number of `/nix/store/...` entries of `fpath` from 1 to 28, and slowed that those fpath globs.

I've tried manually removing `/nix/store` `fpath` entries through very hacky means, and it does confirm my suspicions.

I'll try to override the Zsh package to disable function subdirs and report my findings here.
