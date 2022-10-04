From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Tue, 04 Oct 2022 14:37:37 +0000
Message-ID: <110197.r1130079657@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#pullrequestreview-1130079657
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on both client and server, works fine. Restarting `wg-quick` reinstalls the `--restore-mark` rule correctly in the first position since `-I` is used.

We should probably also remove

https://github.com/NixOS/nixpkgs/blob/d51fd786208f51fbaf36099778a942b915515adf/nixos/modules/services/networking/wg-quick.nix#L331-L333

since this PR fixes the issue.
