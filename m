From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansicolors: init at 1.0.2
Date: Sat, 16 Mar 2024 12:21:33 +0000
Message-ID: <244830.c2001970775@nixpkgs.nixlore.dev>
In-Reply-To: <244830@nixpkgs.nixlore.dev>
References: <244830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244830#issuecomment-2001970775
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> luarocks-packages-updater update is too slow. Is it possible to only luarocks-packages-updater update XXX YYY not update all?

saldy no,  you have to update everything (but you can rin `git add -p`) afterwards.  luarocks-packages-updater hardly worked in parallel because of luarocks limitations that appear to have been lifted in recent releases. `luarocks-packages-updater  --proc 10 update` could be faster.

Alternatively you can do `nix shell nixpkgs#luarocks-nix`, call `luarocks nix luaprompt` and copy/paste the output where it fits
