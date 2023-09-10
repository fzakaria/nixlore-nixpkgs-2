From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fixing import bug for built-in hooks
Date: Sun, 10 Sep 2023 07:40:24 +0000
Message-ID: <251418.c1712740765@nixpkgs.nixlore.dev>
In-Reply-To: <251418@nixpkgs.nixlore.dev>
References: <251418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251418#issuecomment-1712740765
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looking a bit closer at the suggested fix the way the python path is built is a bit wrong. It captures the `pythonPath` generated during build that includes more than just a reference to `python`. A path like the following might be closer to what is needed. There is also `--prefix` or `--suffix` to consider see [make-wrapper.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L29-L30). `pre-commit` lib would be `$out/${pkgs.python311Packages.python.sitePackages}`.
```nix
--prefix PYTHONPATH ${pkgs.python311Packages.python}/${pkgs.python311Packages.python.sitePackages}`
```
