From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 20 Jan 2023 00:37:30 +0000
Message-ID: <194634.c1397786642@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1397786642
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was struggling to build `llvmPackages_15` with `15.0.7` to use as my `stdenv`. Is there an easy way to do that?
> 
> I've tried various combinations of `llvmPackages_15.override` with `gitRelease`, `officialRelease`, and `monorepoSrc` without any luck. Any suggestions?

Ah, I guess this could use some better documentation.

@ConnorBaker Unless you're trying to grab LLVM from somewhere _other_ than the `llvm/llvm-project` repo, you shouldn't need to set `monorepoSrc`; just `officialRelease` (to grab a release like [`15.0.7`](https://github.com/llvm/llvm-project/tree/llvmorg-15.0.7)) **OR** `gitRelease` (to grab a commit like https://github.com/llvm/llvm-project/commit/d5cbaa047004335a29dc3bcaf6aaa1c26fc27f36).

For `15.0.7` I think this should do the trick:
```nix
(nixpkgs.llvmPackages_15.override {
  officialRelease = {
    version = "15.0.7";
    sha256 = "sha256-wjuZQyXQ/jsmvy6y1aksCcEDXGBjuhpgngF3XQJ/T4s=";
  };
}).libcxxStdenv
```
