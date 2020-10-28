From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Wed, 28 Oct 2020 16:05:03 +0000
Message-ID: <101186.c718036662@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-718036662
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still can't reproduce it. Can you try these steps?

1. `git clone https://github.com/NixOS/nixpkgs; cd nixpkgs`
2. `git checkout 533965957ea`
3. `git clone https://github.com/guibou/nixGL`
4. `nix-env -I nixpkgs=$PWD -f nixGL/ -iA nixGLIntel`
5. `nix-build -A qutebrowser`
6. `nixGLIntel result/bin/qutebrowser -T`

This should be completely deterministic as qutebrowser
is running with its default config using the mesa driver 
from the same nixpkgs checkout.

Note: substitute "Intel" with the name of your driver, see https://github.com/guibou/nixGL
