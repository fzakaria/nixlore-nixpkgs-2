From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop -l$NIX_BUILD_CORES
Date: Sun, 02 Oct 2022 15:51:57 +0000
Message-ID: <192447.c1264674193@nixpkgs.nixlore.dev>
In-Reply-To: <192447@nixpkgs.nixlore.dev>
References: <192447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192447#issuecomment-1264674193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion isn't getting support so far, if I understand it correctly, but note that on NixOS the default nix configuration for the local machine is setting **both** to `$(nproc)` and thus the overall limit is quadratic, so the current combination on nixpkgs master seems rather bad for large machines.

Details: the default `nix.conf` will contain
```
cores = 0
max-jobs = auto
```
