From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspcud not working with 22.11
Date: Wed, 28 Dec 2022 14:40:47 +0000
Message-ID: <206333.c1366700771@nixpkgs.nixlore.dev>
In-Reply-To: <206333@nixpkgs.nixlore.dev>
References: <206333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206333#issuecomment-1366700771
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't working, then I realized that I was using the wrong URI in my inputs.

```nix
{
  inputs.unstable.url = "github:NixOS/nixpkgs";                 fixed
  inputs.r2211.url    = "github:NixOS/nixpkgs/release-22.11";   backported
  # wrong URI
  inputs.t2211.url    = "github:NixOS/nixpkgs/22.11";           not backported
  inputs.n2211.url    = "github:NixOS/nixpkgs/nixos-22.11";     not backported
}
```

Thank you :confetti_ball:
