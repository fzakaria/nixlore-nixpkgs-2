From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Wed, 09 Aug 2023 14:03:45 +0000
Message-ID: <244612.c1671390963@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1671390963
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jbedo! 

Where is `$python` coming from in the new version? I would have expected it would need to be an argument to `mkDeriv` for that to work? I was thinking we'd need something like 
```
overrideAttrs (_: rec {python = pkgs.python3.withPackages (ps: [ps.numpy]); ... })
```

then users can `overrideAttrs` themselves to change the python, for example adding extra packages to the `withPackages`. If this doesn't work (because the recursiveness of the attrSet disappears by the time it gets to the user), I think your idea of a more significant refactor would be necessary.
