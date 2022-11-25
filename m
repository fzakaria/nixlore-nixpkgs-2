From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Fri, 25 Nov 2022 01:21:41 +0000
Message-ID: <202754.c1326932385@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1326932385
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 
> ~/dev » sl clone https://github.com/lf-/dotfiles
> 
> watchman sockpath is set as /opt/facebook/watchman/var/run/watchman/jade-state/sock
> 
> ~/dev » cd dotfiles
> 
> dev/dotfiles » ls
> 
> dev/dotfiles » sl 
> 
> watchman sockpath is set as /opt/facebook/watchman/var/run/watchman/jade-state/sock
> 
> dev/dotfiles » pgrep watchman
> 
> dev/dotfiles » sl --version
> 
> Sapling 0.1.20221118-210929-cfbb68aa
> 
> dev/dotfiles » ls /opt
> 
> homebrew
> 
> ```
> 
> 
> 
> Maybe this is interesting? I did `sl config --user ui.debug true`.

Hmm, running these commands using the Darwin build always emits a watchman message? AFAIK watchman is an optional dependency, at least on Linux. Is it possible that it's required on macOS?
