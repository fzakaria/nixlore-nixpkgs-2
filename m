From: "delehef" <delehef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ete3: init at 3.1.2
Date: Fri, 04 Feb 2022 01:01:20 +0000
Message-ID: <150972.c1029543308@nixpkgs.nixlore.dev>
In-Reply-To: <150972@nixpkgs.nixlore.dev>
References: <150972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150972#issuecomment-1029543308
X-GitHub-Login: delehef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I was able to reproduce the error. Turns out that `nixpkgs-review rev master` setup two instances of ete3 (`/nix/store/XXX-python3.10-ete3-3.1.2/bin/ete3` & `/nix/store/YYY-python3.9-ete3-3.1.2/bin/ete3`) for Python 3.9 & 3.10, and that the highest one in `$PATH` is the one for Python 3.10.

However, for some reason, when importing numpy in Python 3.10, it calls upon numpy for 3.9, which you can observe by running `import numpy` in `python3.10` in the very same environment, which produces the very same error. Python 3.9 still imports its own numpy though, and thus does not trigger the same problem.

Still, calling directly ete3 for Python 3.9 (`/nix/store/YYY-python3.9-ete3-3.1.2/bin/ete3` or `/nix/store/ZZZ/bin/ete3
`) fails with a `cannot import name 'TextFace' from 'ete3'` – which is to be expected, as I didn't enable GUI/Qt5 support by default and thus these dependencies are not installed.

I'm not sure if this problem is stemming from my side or from `nixpkgs-review`, as I confess I arrive at the very fringe of my Nix competences.
