From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: inherit from __splicedPackages to fix cross
Date: Sat, 18 Mar 2023 15:55:57 +0000
Message-ID: <220374.c1474885734@nixpkgs.nixlore.dev>
In-Reply-To: <220374@nixpkgs.nixlore.dev>
References: <220374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220374#issuecomment-1474885734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following overlay now causes an infinite recursion

``` 
  plasma5Packages = prev.plasma5Packages.overrideScope (final2: prev2: {
    okular = prev2.okular.override { withSpeech = false; };

    plasma-workspace = prev2.plasma-workspace.overrideAttrs (oldAttrs: {
      buildInputs = oldAttrs.buildInputs or [ ] ++ (with prev2; [ qtimageformats ]);
    });
  });
```
I only changed overrideScope' to overrideScope after seeing the warning and thought that is unexpected.
