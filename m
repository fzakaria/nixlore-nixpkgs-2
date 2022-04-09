From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: 3.5.0 -> 3.5.1
Date: Sat, 09 Apr 2022 14:02:40 +0000
Message-ID: <167945.c1094038723@nixpkgs.nixlore.dev>
In-Reply-To: <167945@nixpkgs.nixlore.dev>
References: <167945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167945#issuecomment-1094038723
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to add in script update yarnOfflineCache?

I'm not sure, there would need to be a tool that can build a generic fixed-output derivation and output the new hash. Actually I'd like to limit the scope of update.sh in the future, as I find it cumbersome to have so much bash code lying around. Ideally it would just be a call to bundix to generate the lock file and everything would need to be done by hand or by another tool like nix-update.

> How to run update.sh via nix-shell?

Haven't used stable Nix for a while, but I think it would be `nix-shell -p mastodon.updateScript`? I'm running `nix shell .#mastodon.updateScript` with Nix with flakes support.
