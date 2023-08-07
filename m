From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jsonschema: add pip test dependency
Date: Mon, 07 Aug 2023 08:11:08 +0000
Message-ID: <247311.c1667398422@nixpkgs.nixlore.dev>
In-Reply-To: <247311@nixpkgs.nixlore.dev>
References: <247311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247311#issuecomment-1667398422
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Won't this cause a collision as it is now?

I am honestly not sure why there isn't one. I echoed `$PYTHONPATH`  and ran
```
${python.interpreter} -c "import sys;print(sys.path)"
```
in the preCheck phase, and neither showed pip more than once. The package still seems to build too. With that said, I also don't mind sitting on this until we can push everything together.
