From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal fails to compile on macos
Date: Sun, 15 May 2022 18:09:56 +0000
Message-ID: <164648.c1126989183@nixpkgs.nixlore.dev>
In-Reply-To: <164648@nixpkgs.nixlore.dev>
References: <164648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164648#issuecomment-1126989183
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bisect isn't quite done, but it looks like the issue was the Nixpkgs-wide LLVM 11 upgrade or one of the commits immediately before/after it. Which is strange, because we already pin LLVM 10!

```
  inherit (callPackages ../development/compilers/crystal {
    llvmPackages = if stdenv.system == "aarch64-darwin" then llvmPackages_11 else llvmPackages_10;
  })
    crystal_1_0
    crystal_1_1
    crystal_1_2
    crystal;
```
