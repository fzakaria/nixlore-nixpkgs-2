From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 30 Aug 2021 22:18:05 +0000
Message-ID: <136101.c908742913@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-908742913
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding your problem: it doesn't really seem like Oni2 actually supports Wayland (onivim/oni2#3438), but I guess there is way to get it working if `nix-shell --pure` works... maybe. Maybe not.

Could you please try unsetting `$BROWSER`, `rm -rf ~/.config/oni2` and running applications again. In my case, it stuck in the infinite loop. I don't really know, why, but this seems to be somehow related.
I also wonder if `nix-shell --pure` clears all the "Wayland" stuff or not. Maybe worths comparing regular environment and pure environment with `git diff`.

... or I just can mark Oni2 as currently broken for wayland.
Does it work through xWayland?
