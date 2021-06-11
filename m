From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCE image Segmentation fault during build for 21.05
Date: Fri, 11 Jun 2021 09:17:32 +0000
Message-ID: <125982.c859423385@nixpkgs.nixlore.dev>
In-Reply-To: <125982@nixpkgs.nixlore.dev>
References: <125982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125982#issuecomment-859423385
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try to build from diff branches with the same error

try to replicate as well step by step the script with the same error all info below.
```
BUCKET_NAME=mudrii-nixos nixos/maintainers/scripts/gce/create-gce.sh 
nixos/maintainers/scripts/gce/create-gce.sh: line 15: 116060 Segmentation fault      (core dumped) nix-build '<nixpkgs/nixos/lib/eval-config.nix>' -A config.system.build.googleComputeImage --arg modules "[ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]" --argstr system x86_64-linux -o gce -j 10
```
```
export BUCKET_NAME=mudrii-nixos
export TIMESTAMP="$(date +%Y%m%d%H%M)"

nix-build '<nixpkgs/nixos/lib/ev
>    -A config.system.build.googleComputeImage \
>    --arg modules "[ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]" \
>    --argstr system x86_64-linux \
>    -o gce \
>    -j 10
Segmentation fault (core dumped)
```
Any help?
