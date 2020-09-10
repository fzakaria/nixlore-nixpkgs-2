From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: fix overwriting of tls settings in config
Date: Thu, 10 Sep 2020 06:25:47 +0000
Message-ID: <97618.c690017450@nixpkgs.nixlore.dev>
In-Reply-To: <97618@nixpkgs.nixlore.dev>
References: <97618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97618#issuecomment-690017450
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix! You can see in the PR that [it originally used another way of merging the JSON](https://github.com/NixOS/nixpkgs/pull/97217#issuecomment-688658299), which caused issues because the way the merge was done didn't create a derivation, which is the reason why `jq` was used in the end.

I checked your PR and the problem seems to be back, since running `nix-build -A nixos/tests/caddy.nix` fails like before.
