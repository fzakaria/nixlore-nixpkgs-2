From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mdformat-beautysh: add missing input
Date: Sat, 12 Aug 2023 08:04:10 +0000
Message-ID: <248677.c1675777476@nixpkgs.nixlore.dev>
In-Reply-To: <248677@nixpkgs.nixlore.dev>
References: <248677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248677#issuecomment-1675777476
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into this. ~Adding `wheel` is the right thing to do~ (since this is using poetry-core, I now think wheel isn't needed), but I think the reason this is failing only for the Python 3.11 build is because `beautysh` in propagatedBuildInputs is built with buildPythonApplication. I think we should fix this by moving it into python-modules. 

When I echo $PYTHONPATH in preBuild, we see a lot of Python 3.10 stuff in the path:
>/nix/store/idi290dsmxlx808cjls2ybzg97m4j8nn-beautysh-6.2.1/lib/python3.10/site-packages:/nix/store/9i5a9l5bm3krnqjrj4iy1c5q1b6srqdg-python3.10-colorama-0.4.6/lib/python3.10/site-packages:/nix/store/6xmv46hawz0iqgvzwllmagzqc9pws00d-python3-3.10.12/lib/python3.10/site-packages:/nix/store/jcrhwypjidw5hm5kx62ca51qprrb181z-python3.10-setuptools-67.4.0/lib/python3.10/site-packages:/nix/store/szmyxqp3c9b0dqr0mjfkwgb0q37xdc1d-python3.10-types-colorama-0.4.15.12/lib/python3.10/site-packages:/nix/store/l0p3xkxq543hb44nzq77ic1nb2lk817n-python3.10-types-setuptools-67.4.0.3/lib/python3.10/site-packages
