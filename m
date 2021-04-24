From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nagios: use the correct option to restart on config change
Date: Sat, 24 Apr 2021 16:34:09 +0000
Message-ID: <120537.c826118419@nixpkgs.nixlore.dev>
In-Reply-To: <120537@nixpkgs.nixlore.dev>
References: <120537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120537#issuecomment-826118419
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can combine `restartTriggers = [ ... ];` with `reloadIfChanged = true;`... but as mentioned I wouldn't suggest this for what we ship.

The scenario where this is useful would be when you automatically reboot your server every time you update your system but you want to avoid service restarts when you change configuration.
