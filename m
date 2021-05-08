From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glcontext: init at 2.3.3 and add as moderngl dep
Date: Sat, 08 May 2021 20:52:28 +0000
Message-ID: <121439.c835508720@nixpkgs.nixlore.dev>
In-Reply-To: <121439@nixpkgs.nixlore.dev>
References: <121439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121439#issuecomment-835508720
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @tpwrules, your solution really looks like the way to do it! Now tests succeed in a nix-shell without any additional `$LD_LIBRARY_PATH` setting. If i run the tests during build i still have to add something like
```
  checkPhase = ''
    export LD_LIBRARY_PATH=./build/lib.linux-x86_64-3.8/glcontext:$LD_LIBRARY_PATH
    pytest -v tests/
  '';
```
in order to make it to the point where opening display fails. Otherwise pytest fails with
```
E       Exception: libGL.so.1 not found in /lib, /usr/lib or LD_LIBRARY_PATH
```
If you completely omit `checkPhase`  pytest fails with
```
E       ImportError: cannot import name 'x11' from 'glcontext' (/build/source/glcontext/__init__.py)
```
So it doesn't even find the x11 extension ?! I wish i could understand this, one day...
However just posting this for completeness' sake.

Will use your solution with `postPatch`, remove dummy `checkPhase` as @collares suggested and add reference to the discussion in comment.
