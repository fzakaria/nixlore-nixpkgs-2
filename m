From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.2 -> 1.17.0
Date: Sun, 03 Jan 2021 12:01:20 +0000
Message-ID: <108130.c753606579@nixpkgs.nixlore.dev>
In-Reply-To: <108130@nixpkgs.nixlore.dev>
References: <108130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108130#issuecomment-753606579
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can check Nix versions here:
- I got the issue with 2.4pre20201201_5a6ddb3 `error: stack overflow (possible infinite recursion)`
- Hydra had the issue with nix-2.4pre20201118_79aa7d9 `error: unexpected end-of-file`
- 2.3.10 on nixos-unstable `error: unexpected end-of-file`
- 2.3.9 on nixos-20.09 `error: unexpected end-of-file`
- 2.3.6 on nixos-20.03 `error: unexpected end-of-file`

~Also regarding tail call optimization https://github.com/NixOS/nix/issues/1150.~

Adjusting ulimit resolves the issue https://github.com/NixOS/nix/issues/3821#issuecomment-723513646, https://github.com/NixOS/nix/issues/3462#issue-590944752. Derivation is 5 MB, which is pretty huge. Old version is 3.2 MB. Upstream issue https://github.com/svanderburg/node2nix/issues/46.
