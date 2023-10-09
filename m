From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minicom: 2.8 -> 2.9
Date: Mon, 09 Oct 2023 07:50:43 +0000
Message-ID: <256771.c1752501515@nixpkgs.nixlore.dev>
In-Reply-To: <256771@nixpkgs.nixlore.dev>
References: <256771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256771#issuecomment-1752501515
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been afk for a little while - thank you for your patience @hzeller .

We typically don't bring in top-level attrsets such as darwin, but instead pass through the required attributes directly from `all-packages.nix`. Here's an example for minidsp (I don't use this - it's just an example):

```nix
{
  minidsp = callPackage ../applications/audio/minidsp {
    inherit (darwin.apple_sdk.frameworks) AppKit IOKit;
  };
}
```
