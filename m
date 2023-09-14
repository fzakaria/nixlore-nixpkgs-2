From: "avrahamappel" <avrahamappel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: slight refactor
Date: Thu, 14 Sep 2023 16:34:55 +0000
Message-ID: <254817.c1719782961@nixpkgs.nixlore.dev>
In-Reply-To: <254817@nixpkgs.nixlore.dev>
References: <254817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254817#issuecomment-1719782961
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol 

Yeah sorry, I should have elaborated on this in the PR description.

The issue I was having was using phpactor with Neovim LSP. When I'd open a PHP file I'd see the following message:

```
Spawning language server with cmd: `/nix/store/nrrb6nd35r00gpz4ljc9hn2csfgic1zf-phpactor-2023.01.21/bin/phpactor` failed with error message: Unknown system error -8: Unknown system error -8
```

I was able to run phpactor directly from the command line without a problem (using zsh and direnv), but if I jumped into a `nix-shell` and tried running it, I'd get this:

```
/nix/store/nrrb6nd35r00gpz4ljc9hn2csfgic1zf-phpactor-2023.01.21/bin/phpactor: line 2: ?php: No such file or directory
/nix/store/nrrb6nd35r00gpz4ljc9hn2csfgic1zf-phpactor-2023.01.21/bin/phpactor: line 4: use: command not found
/nix/store/nrrb6nd35r00gpz4ljc9hn2csfgic1zf-phpactor-2023.01.21/bin/phpactor: line 5: use: command not found
/nix/store/nrrb6nd35r00gpz4ljc9hn2csfgic1zf-phpactor-2023.01.21/bin/phpactor: line 8: syntax error near unexpected token `['
/nix/store/nrrb6nd35r00gpz4ljc9hn2csfgic1zf-phpactor-2023.01.21/bin/phpactor: line 8: `foreach (['
```

I noticed that other tools like `psalm` using `makeWrapper` worked fine.

Eventually I found the issue explained in the SO link I found above, and decided to make a PR.

I'm using macOS Ventura 13.5.2.
