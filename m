From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix treesitter updates
Date: Sun, 15 Oct 2023 17:19:42 +0000
Message-ID: <260927.c1763452371@nixpkgs.nixlore.dev>
In-Reply-To: <260927@nixpkgs.nixlore.dev>
References: <260927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260927#issuecomment-1763452371
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The new version of the script seems more obscure and slower than the old version. When I look at the output, I fear that it is doing things twice. For instance 1345 plugins were checked appears twice.

Looking at the code it might appear twice when there are redirects (it runs updates twice). I think this predates the refactor, the cache system is kinda broken, rerunning the script should be instant but instead it rechecks everything, I would prefer to rely on nix caching via nix prefetch like it's done for nvim-treesitter plugins. But that's for someone else or at least not me before 23.11

> Secondly, the plugins update commit as expected, but the nvim-treesitter grammars update the file without committing like it was the case before.

What if you pass --nixpkgs as an argument ? this commits only if detects being in a nixpkgs checkout and the changes might have broken that. But the behaviour when not in a nixpkgs checkout is not well defined, I think it should just skip the treesitter part with a warning probably
