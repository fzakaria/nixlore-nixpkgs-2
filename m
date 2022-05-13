From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine{Unstable,Staging}: 7.4 -> 7.8; winetricks: 20210825 -> 20220411
Date: Fri, 13 May 2022 10:36:25 +0000
Message-ID: <170943.c1125901702@nixpkgs.nixlore.dev>
In-Reply-To: <170943@nixpkgs.nixlore.dev>
References: <170943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170943#issuecomment-1125901702
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to test/review it as is, but honestly I don't know how to reduce the count of build-cores.

I tried something like:
```
NIX_BUILD_CORES=1 nix build -j 1 .#wineWowPackages.staging
```

But that's not working...

Regardless of that, I would suggest setting `enableParallelBuilding = false` so that no-one else runs into this issue, and set it back to true in this PR: #172617
