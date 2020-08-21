From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update ROCm to 3.7.0
Date: Fri, 21 Aug 2020 09:20:54 +0000
Message-ID: <95489.c678137447@nixpkgs.nixlore.dev>
In-Reply-To: <95489@nixpkgs.nixlore.dev>
References: <95489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95489#issuecomment-678137447
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that was a fast update! `clinfo` now reports image support without needing to install the -ext package.

Two things I noticed:
`clinfo` does not seem to run by default: `clinfo: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory`
Setting `set -x LD_LIBRARY_PATH (nix-build -E 'import <nixpkgs>' -A 'gcc.cc.lib')/lib64` makes it work. That does not seem to be a problem of this PR, `nix-shell -p rocm-opencl-runtime` shows the same behavior.

I tried to run the same OpenCL samples as last time, though it seems like they hang my GPU now (`set -x OCL_ICD_VENDORS ~/.cache/nixpkgs-review/pr-95489/results/rocm-opencl-icd/etc/OpenCL/vendors/` hangs while `set -x OCL_ICD_VENDORS (nix-build -E 'import <nixpkgs>' -A 'rocm-opencl-icd')/etc/OpenCL/vendors/` works fine). I’m on navi/gfx10 tough, which is not yet officially supported by ROCm, so I guess it’s ok, if it doesn’t run there.
