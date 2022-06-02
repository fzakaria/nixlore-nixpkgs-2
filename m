From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.catboost: mark cuda build as broken
Date: Thu, 02 Jun 2022 12:17:18 +0000
Message-ID: <173473.c1144795834@nixpkgs.nixlore.dev>
In-Reply-To: <173473@nixpkgs.nixlore.dev>
References: <173473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173473#issuecomment-1144795834
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was too hasty, turns out `catboost` simply ignores `config.cudaSupport`:

https://github.com/NixOS/nixpkgs/blob/152e9283c5b91174be7b33eef68a1496ccbc1507/pkgs/top-level/python-packages.nix#L1530
https://github.com/NixOS/nixpkgs/blob/152e9283c5b91174be7b33eef68a1496ccbc1507/pkgs/development/python-modules/catboost/default.nix#L4

So the CI is still attempting and failing the build: https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fr0qwndmx6v6qj5dwhqmc80hyq5rimk8b-python3.10-catboost-0.24.4.drv/log?via-job=65f04040-4182-49bb-a913-8112b7d6a453
And it's actually not a cuda-enabled build

I'll follow up to mark the package status properly
