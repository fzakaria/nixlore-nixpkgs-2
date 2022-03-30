From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatoolkit=5F11:_cudatoolkit=5F11=5F6_?= =?utf-8?q?=E2=86=92_cudatoolkit=5F11=5F5?=
Date: Wed, 30 Mar 2022 06:22:15 +0000
Message-ID: <166359.c1082669708@nixpkgs.nixlore.dev>
In-Reply-To: <166359@nixpkgs.nixlore.dev>
References: <166359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166359#issuecomment-1082669708
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cudnn_8_1_cudatoolkit_11 failure is expected since that violates version constraints between the two. Perhaps we should remove cudnn_8_1_cudatoolkit_11 at some point, but I don't think that's necessary in this PR. 

That's also causing the cupy failure:
```
[nix-shell:~/.cache/nixpkgs-review/pr-166359-2/nixpkgs]$ nix-build -A python3Packages.cupy
error: Package ‘cudatoolkit-11.5-cudnn-8.1.1’ in /home/ubuntu/.cache/nixpkgs-review/pr-166359-2/nixpkgs/pkgs/development/libraries/science/math/cudnn/generic.nix:90 is marked as broken, refusing to evaluate.
```
But that should all get fixed in https://github.com/NixOS/nixpkgs/pull/166276 anyways.
