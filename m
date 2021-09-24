From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] resholve: 0.6.0 -> 0.6.6, add resholveScript* fns
Date: Fri, 24 Sep 2021 03:02:33 +0000
Message-ID: <139253.c926305899@nixpkgs.nixlore.dev>
In-Reply-To: <139253@nixpkgs.nixlore.dev>
References: <139253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139253#issuecomment-926305899
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand these comments don't pertain to the current PR, so feel free to ignore them if you don't have time.

No worries. I'm leery of picking at the trivial stuff atm not because I don't think it's worth fixing--I prefer fixing them before I have a chance to forget--but mostly because the ofborg darwin checks are behind atm.

> This doesn't need to be handled in that PR, but I thought you might want to know
> `convienience.` -> `convenience`
> `isnert` -> `insert`

Fixed locally. 

A lot of the remaining parts hinge on information in the manpage. resholve is still lacking some important automation (particularly wrt single-sourcing the docs and maintaining the Nix expressions on both ends). I'd like to have ~full docs for the Nix and CLI APIs, but for now I'm offloading as much as I feel like I can get by with on the manpage.

I've added a local note to make the necessity of the manpage more evident.

> ...
> shouldn't the flag to `--fake` be `function` instead of just `f:` ?

No, but it's a fair question! In the Nix API I generally model verbose-but-explicit forms, but there's also an abbreviated version of the fake forms supported at the CLI. The doc here is trying to bridge between the two APIs by demonstrating how the terse manpage form translates to the verbose Nix form. But yeah, you need both to decode it. 

(If anyone reading this has a handle on patterns for granular single-sourcing like this, I have an issue open at abathur/resholve#19).

> ...
> I still can't figure out what the `xargs = [ "ls" ];` does.
> ...
> I still can't understand the following lines
> `"." = [ "$HOME" ];`
> ` "$LS" = [ "exa" ];` shouldn't that line be in the fix section ?

I can explain these (and don't mind doing so!) but I am curious if the manpage clarifies them for you (or if you've already read it and they were still unclear.) Don't feel obliged, though.
