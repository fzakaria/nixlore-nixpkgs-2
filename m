From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackagesExtensions: override all Python package sets at once
Date: Wed, 06 Apr 2022 14:19:54 +0000
Message-ID: <91850.c1090329135@nixpkgs.nixlore.dev>
In-Reply-To: <91850@nixpkgs.nixlore.dev>
References: <91850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91850#issuecomment-1090329135
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it came up, I typically use
```
        # Remove when https://github.com/NixOS/nixpkgs/pull/91850 is fixed.
        python3 = let
          self = prev.python3.override {
            inherit self;
            packageOverrides = nixpkgs.lib.composeManyExtensions final.pythonPackagesOverrides;
          };
        in self;

```
in overlays in flakes.
