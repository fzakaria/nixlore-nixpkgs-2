From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 06 Oct 2023 08:55:27 +0000
Message-ID: <258614.c1750227959@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1750227959
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm fails to build on native armv7l-linux:
```
********************
Failed Tests (2):
  LLVM :: CodeGen/RISCV/attributes.ll
  LLVM :: CodeGen/RISCV/xtheadmempair.ll


Testing Time: 112.98s
  Skipped          :    35
  Unsupported      :  2012
  Passed           : 53774
  Expectedly Failed:   182
  Failed           :     2
FAILED: CMakeFiles/check-all /build/llvm-src-17.0.2/llvm/build/CMakeFiles/check-all
cd /build/llvm-src-17.0.2/llvm/build && /nix/store/vmlbfx3pw9j3wx7vri7vyjgq7id1bzk5-python3-3.10.12-env/bin/python3.10 /build/llvm-src-17.0.2/llvm/build/./bin/llvm-lit -svj80 --no-progress-bar --param polly_site_config=/build/llvm-src-17.0.2/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/build/llvm-src-17.0.2/llvm/build/tools/polly/test/Unit/lit.site.cfg /build/llvm-src-17.0.2/llvm/build/tools/polly/test /build/llvm-src-17.0.2/llvm/build/utils/lit /build/llvm-src-17.0.2/llvm/build/test
ninja: build stopped: subcommand failed.
```
Full log: 
[llvm-17.0.2.log](https://github.com/NixOS/nixpkgs/files/12828991/llvm-17.0.2.log)
