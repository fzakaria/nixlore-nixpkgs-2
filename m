From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.einops: fixed tests
Date: Mon, 10 Jan 2022 08:03:32 +0000
Message-ID: <152291.c1008620125@nixpkgs.nixlore.dev>
In-Reply-To: <152291@nixpkgs.nixlore.dev>
References: <152291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152291#issuecomment-1008620125
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried running nixpkgs-review on this PR and it's still hung up right after `test_reduce_symbolic ... ok`. I'm running an AWS EC2 m5.24xlarge instance. I believe this reproduces the issue that ofborg and @veprbl are running into.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.87, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334578.75f3534c98a, nix-ld"`
 - channels(skainswo): `"home-manager, nixpkgs-unstable-22.05pre343295.adf7f03d3bf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I believe it should be reproducible running on any of the m5 instances (at least).

@yl3dy What kind of CPU are you running OOC? Anything else unusual about your setup?
