From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fix `pytorchWithCuda`, fix `cupy`, upgrade `cudnn`
Date: Sun, 03 Apr 2022 01:56:00 +0000
Message-ID: <166784.c1086758293@nixpkgs.nixlore.dev>
In-Reply-To: <166784@nixpkgs.nixlore.dev>
References: <166784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166784#issuecomment-1086758293
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.caffe` used to succeed and now [fails](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F86zrhcbawwmy41w611fm414v6ad9cks9-caffe-1.0.drv/log?via-job=6155d6f6-3611-42c3-9d11-7aff2c36e9d9) with

```
caffe> -- Found cuDNN: ver. ??? found (include: /nix/store/jrj8x3764iq0iz2gqa1pdv24l08ihl6k-cudatoolkit-10.2-cudnn-8.3.2/include, library: /nix/store/
jrj8x3764iq0iz2gqa1pdv24l08ihl6k-cudatoolkit-10.2-cudnn-8.3.2/lib/libcudnn.so)
caffe> CMake Error at cmake/Cuda.cmake:221 (message):
caffe>   cuDNN version >3 is required.
```


EDIT: tested like below

```nix
with (import ./. {
  config.allowUnfree = true;
  config.cudaSupport = true;
});

mkShell {
  buildInputs = [
    python310Packages.caffe
  ];
}
```

or like this:

```bash
$ nix build github:SomeoneSerge/nixpkgs-unfree/e244a94864998f2b3edd927a6b4b4680718f406b#python39Packages.caffe
```
