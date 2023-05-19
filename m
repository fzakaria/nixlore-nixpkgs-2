From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages311.pysha3: replace with safe-pysha3
Date: Fri, 19 May 2023 20:42:57 +0000
Message-ID: <232845.c1555224199@nixpkgs.nixlore.dev>
In-Reply-To: <232845@nixpkgs.nixlore.dev>
References: <232845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232845#issuecomment-1555224199
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's documented, but you can usually figure it out by looking in `pkgs/top-level/all-packages.nix`:

```
  python27Packages = python27.pkgs;
  python38Packages = python38.pkgs;
  python39Packages = python39.pkgs;
  python310Packages = recurseIntoAttrs python310.pkgs;
  python311Packages = recurseIntoAttrs python311.pkgs;
  python312Packages = python312.pkgs;
```

Only the package sets with `recurseIntoAttrs` are built and cached.
