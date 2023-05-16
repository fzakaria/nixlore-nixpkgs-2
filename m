From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rocm-llvm-llvm` build failure on x86_64-linux as of `a3fe0933`
Date: Tue, 16 May 2023 23:08:32 +0000
Message-ID: <231777.c1550470929@nixpkgs.nixlore.dev>
In-Reply-To: <231777@nixpkgs.nixlore.dev>
References: <231777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231777#issuecomment-1550470929
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait a second, I just realized that it wasn't running out of space on hydra: https://hydra.nixos.org/job/nixpkgs/trunk/llvmPackages_rocm.llvm.x86_64-linux/all

It looks like it was just failing on whatever device you're running nixpkgs-upkeep on (because it wasn't cached yet and tried to build it from source).

Well... I still think it's useful to mark the ROCm build of llvm as `big-parallel` anyway 😅
