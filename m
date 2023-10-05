From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Thu, 05 Oct 2023 08:29:54 +0000
Message-ID: <258968.r1659210134@nixpkgs.nixlore.dev>
In-Reply-To: <258968@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#pullrequestreview-1659210134
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! I am happy to see people use uhd directly (and not only as gnuradio's dependency), and that these flags are of use :). I am rather sure that if you'd compare `nix-store --query --references $(nix-build -A uhd)`, with and without utils enabled, you'll notice that now Python is there as well. Could you please verify that? I'm asking because I want `gnuradio{,3_{8,9}}Minimal` derivations to not reference python, even if indirectly.

We could take this PR further and create a `uhd` and `uhdMinimal` derivations, with more and less features enabled in each accordingly. Then, we could write something like:

```nix
gnuradioMinimal = callPackage .../wrapper.nix {
  unwrapped = callPackage .../default.nix {
    uhd = uhdMinimal;
  };
};
```
