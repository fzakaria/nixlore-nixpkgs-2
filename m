From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Tue, 15 Sep 2020 06:09:13 +0000
Message-ID: <97401.c692487967@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-692487967
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `blender-rocm = blender.override { mesa = mesa-rocm; };`
> 
> Blender doesn't seem to have a mesa input?

Sorry. I misremember. I may have rebuilt my system with

```
  mesa = callPackage ../development/libraries/mesa {
    llvmPackages = llvmPackages_rocm;
    inherit (darwin.apple_sdk.frameworks) OpenGL;
    inherit (darwin.apple_sdk.libs) Xplugin;
  };
```

Which should be equivalent to having an overlay `mesa = self.mesa.override { llvmPackages = llvmPackages_rocm; };`

But I am a bit nervous about switching Mesa to a vendor-forked (IIRC prerelease) of LLVM.

We should just document this incompatibility for 20.09 and then perhaps land something like the proposed branch/module in master/21.03. But that definitely requires more testing.
