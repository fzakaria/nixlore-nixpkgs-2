From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: tailwindcss cli
Date: Tue, 14 Dec 2021 12:47:11 +0000
Message-ID: <149333.c993505058@nixpkgs.nixlore.dev>
In-Reply-To: <149333@nixpkgs.nixlore.dev>
References: <149333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149333#issuecomment-993505058
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# pkgs/top-level/all-packages.nix
  nodePackages = dontRecurseIntoAttrs nodejs.pkgs;
```

I believe `dontRecurseIntoAttrs` means something along the lines of only evaluate the values you need. The packages that do show up have been evaluated because they have been aliased elsewhere or because they may be a dependency of another package that has been evaluated.
