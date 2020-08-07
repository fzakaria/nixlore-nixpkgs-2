From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: fix Darwin build by disabling GCD
Date: Fri, 07 Aug 2020 07:03:26 +0000
Message-ID: <94750.c670364062@nixpkgs.nixlore.dev>
In-Reply-To: <94750@nixpkgs.nixlore.dev>
References: <94750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94750#issuecomment-670364062
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds successfully on my MacBook now:

```
❯ nix-shell -p 'with import ./default.nix {}; python37.withPackages (ps: with ps; [ pytorch ])'
>>> torch.randn((10,)) @ torch.randn((10,))
tensor(6.7712)
```

So, this is ready for review.
