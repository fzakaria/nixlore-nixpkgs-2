From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: use python3Packages instead of python3.pkgs
Date: Tue, 07 Nov 2023 23:36:16 +0000
Message-ID: <256816.c1800424389@nixpkgs.nixlore.dev>
In-Reply-To: <256816@nixpkgs.nixlore.dev>
References: <256816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256816#issuecomment-1800424389
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Why not? How would you suggest to override the package set _and_ create an environment. `overrideScope` will need to work together with `withPackages`.

Once `python` is moved inside the set then `pythonXPackages.overrideScope` will work

```
> (python3Packages.overrideScope (self: super: { atest = super.black; })).python.withPackages (p: [ p.atest ])
error: attribute 'atest' missing
```

at the moment it does not work
