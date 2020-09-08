From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Tue, 08 Sep 2020 18:42:06 +0000
Message-ID: <95824.c689064300@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-689064300
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version does not seem to detect the GPU: the test give the following warning
> 
> ```
> running install tests
> 2020-09-08 14:18:26.149228: W tensorflow/stream_executor/platform/default/dso_loader.cc:59] Could not load dynamic library 'libcudart.so.11.0'; dlerror: libcudart.so.11.0: cannot open shared object file: No such file or directory
> 2020-09-08 14:18:26.149249: I tensorflow/stream_executor/cuda/cudart_stub.cc:29] Ignore above cudart dlerror if you do not have a GPU set up on your machine.
> ```

Interesting, I am getting that error as well, but it works fine after the build. The library has the correct run path:

```
~/git/nixpkgs % nix-store -qR result | grep tensorflow
/nix/store/9izlv1wfn49vlyj7j8qs8m494xmfxk2g-tensorflow-gpu-2.3.0
/nix/store/mrixac4pmfcbw1fxrr4yz21hvkkw3y5y-python3.8-tensorflow-estimator-2.3.0
/nix/store/crl90k2mx6jwb8f83ig6x4nqlj4inw4z-python3.8-tensorflow-gpu-2.3.0
~/git/nixpkgs % readelf -d /nix/store/crl90k2mx6jwb8f83ig6x4nqlj4inw4z-python3.8-tensorflow-gpu-2.3.0/lib/python3.8/site-packages/tensorflow/libtensorflow_framework.so.2 | grep RUNPATH
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/p17p07xik81wk1x29a2090ch16v0rnas-cudatoolkit-11.0.3/lib:/nix/store/q2fff3393cbpg9lxplzqy36w450z57yg-cudatoolkit-11.0.3-lib/lib:/nix/store/avccwb3n8qp4pn9f2nrl47vfg1dycjf7-cudatoolkit-11.0-cudnn-8.0.2/lib:/nix/store/94f02852kwlckrm3m2f319l34mgk6h07-nccl-2.7.8-1-cuda-11.0/lib:/run/opengl-driver/lib:$ORIGIN/:/nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib:/nix/store/pb463zhmbbldgwrb6v79cpq07drwj8f0-gcc-9.3.0-lib/lib]
```

Not sure why it fails during the check phase, maybe it is not loading the module from `$out` and therefor doesn't use the `patchelf`-fixed version?

At any rate, even if this is fixed, the check would fail to run on the GPU, because `/dev/nvidia*` are not available in the sandbox.

Could you try if the module works with your GPU after the build?
