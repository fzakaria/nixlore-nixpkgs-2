From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: pythonXPackages point to pythonXXPackages
Date: Sun, 27 Mar 2022 19:55:46 +0000
Message-ID: <165994.c1080007577@nixpkgs.nixlore.dev>
In-Reply-To: <165994@nixpkgs.nixlore.dev>
References: <165994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165994#issuecomment-1080007577
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it shows that this will have many rebuilds, however this will have 0 rebuilds

it can be confirmed with
```bash
nix eval ".#python3Packages.aadict.drvPath" && git apply - <<< $(curl -s https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/165994.patch) && nix eval ".#python3Packages.aadict.drvPath"
```
