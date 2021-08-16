From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soupault: init at 3.1.0
Date: Mon, 16 Aug 2021 17:48:06 +0000
Message-ID: <134306.c899699074@nixpkgs.nixlore.dev>
In-Reply-To: <134306@nixpkgs.nixlore.dev>
References: <134306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134306#issuecomment-899699074
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to move `mv $out/bin/README.md $out/bin/LICENCE $out/share/doc/`? I tried `postInstall` I got errors saying the files didn't exist. `tree`-ing the resulting store:

```
/nix/store/$SHA256-soupault/bin/
├── LICENSE
├── README.md
└── soupault
```

I might assume this is something with `buildDunePackage` or `dune` itself being kind and bringing along the license even if it's in the wrong folder, but I have never used `dune`.
