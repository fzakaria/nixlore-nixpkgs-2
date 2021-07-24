From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Sat, 24 Jul 2021 01:45:22 +0000
Message-ID: <131118.r714194577@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#pullrequestreview-714194577
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @etu, FYI I still maintain this old PR https://github.com/NixOS/nixpkgs/pull/98455 which uses another approach: using multiple systemd services. I find it more efficient to have syncoid runs in parallel (as it could be to different hosts), and clearer wrt. error reporting (eg. in Prometheus) to have different services, would you agree to rebase your syncoid-related work (the `zfs allow` on datasets instead of pools) upon this PR?

If yes, you could send me a pull request against https://github.com/ju1m/nixpkgs/tree/syncoid-split and put a review on https://github.com/NixOS/nixpkgs/pull/98455 . Sorry this would imply you dropping some code, I wish merging against Nixpkgs were not lagging almost a year like that.
Thanks anyway for spotting that too broad `zfs allow` :)
