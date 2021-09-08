From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Warn about options without type
Date: Wed, 08 Sep 2021 19:14:43 +0000
Message-ID: <127066.c915501651@nixpkgs.nixlore.dev>
In-Reply-To: <127066@nixpkgs.nixlore.dev>
References: <127066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127066#issuecomment-915501651
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I tried that but there are actually a lot of internal options that have no type. Going for all options in the manual is a good start in my opinion without having to touch a lot of options.
Adding that second warning results in:
```
$ nix-build --check nixos/tests/simple.nix 2>&1 | grep -c 'has no type'
375
```
