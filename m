From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Sun, 16 Aug 2020 16:05:26 +0000
Message-ID: <95605.c674544858@nixpkgs.nixlore.dev>
In-Reply-To: <95605@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#issuecomment-674544858
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test:

```
$ nix-shell --expr "let pkgs = import ./default.nix {}; in pkgs.mkShell { buildInputs = [(pkgs.python3.withPackages (pp: [pp.librosa ]))]; }" --run "python -c 'import librosa; print(librosa.__version__)'"
0.8.0
```

while previously it throwed a:

```
ModuleNotFoundError: No module named 'numba.decorators'
```
