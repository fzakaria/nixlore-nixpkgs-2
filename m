From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.t-smart-tmux-session-manager: init at 2.8.0
Date: Tue, 31 Oct 2023 04:33:17 +0000
Message-ID: <252214.c1786431391@nixpkgs.nixlore.dev>
In-Reply-To: <252214@nixpkgs.nixlore.dev>
References: <252214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252214#issuecomment-1786431391
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use the `t` command when not in tmux?

Something like:

```nix
postInstall = ''
  mv $target/bin $out/
'';
```

It seems other tmux plugins replace `fzf` and other bins with their full path (in case people don't have them installed). Not all plugins have them though.

maybe something like:

```nix
# for the t shell script
wrapProgram $out/bin/t \
        --prefix PATH : ${with pkgs; lib.makeBinPath (
        [ pkgs.fzf pkgs.zoxide ... ]
        )}

# for tmux files
find $target -type f -print0 | xargs -0 sed -i -e 's|fzf |${pkgs.fzf}/bin/fzf |g'
# ...
```
