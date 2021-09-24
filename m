From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] resholve: 0.6.0 -> 0.6.6, add resholveScript* fns
Date: Fri, 24 Sep 2021 02:11:54 +0000
Message-ID: <139253.c926290569@nixpkgs.nixlore.dev>
In-Reply-To: <139253@nixpkgs.nixlore.dev>
References: <139253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139253#issuecomment-926290569
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I was just reading the whole doc again to make sure I understood and found a couple of typos.
This doesn't need to be handled in that PR, but I thought you might want to know
`convienience.` -> `convenience`
`isnert` -> `insert`

you have the following paragraph
```
# --fake 'f:setUp;tearDown builtin:setopt source:/etc/bashrc'
fake = {
  # fake accepts the initial of valid identifier types as a CLI convienience.
  # Use full names in the Nix API.
  function = [ "setUp" "tearDown" ];
  builtin = [ "setopt" ];
  source = [ "/etc/bashrc" ];
};
```
shouldn't the flag to `--fake` be `function` instead of just `f:` ?

in the following paragraph
```
# --fix 'aliases xargs:ls $GIT:gix'
fix = {
  # all single-word directives use `true` as value
  aliases = true;
  xargs = [ "ls" ];
  "$GIT" = [ "gix" ];
};
```
I still can't figure out what the `xargs = [ "ls" ];` does.

in the following paragraph
```
# --keep 'which:git;ls .:$HOME $LS:exa /etc/bashrc ~/.bashrc'
keep = {
  which = [ "git" "ls" ];
  "." = [ "$HOME" ];
  "$LS" = [ "exa" ];
  "/etc/bashrc" = true;
  "~/.bashrc" = true;
};
```
I still can't understand the following lines
`"." = [ "$HOME" ];`
` "$LS" = [ "exa" ];` shouldn't that line be in the fix section ?

The doc is otherwise amazing!

I understand these comments don't pertain to the current PR, so feel free to ignore them if you don't have time.
