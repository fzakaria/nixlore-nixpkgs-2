From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: not reproducible
Date: Thu, 14 Dec 2023 17:06:27 +0000
Message-ID: <229858.c1856233600@nixpkgs.nixlore.dev>
In-Reply-To: <229858@nixpkgs.nixlore.dev>
References: <229858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229858#issuecomment-1856233600
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce this with:
```
nix-build '<nixpkgs>' -A  rustPackages.rustc-unwrapped --check --keep-failed
```
But I got 3 times the same derivation `/nix/store/praqicbhpa137gq0mb9ygg9c7wyripnk-rustc-1.74.0` accros 2 different machines (1 NixOS, 1 Arch).

I used the following commit on nixpkgs https://github.com/NixOS/nixpkgs/commit/3a360cf8a10d8987c7fb28e4a55239026c0dec98 which was latest master at the time.

Did I do something wrong or is the reproducibility better with 1.74.0?
