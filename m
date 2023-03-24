From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torch-bin: misleading license
Date: Fri, 24 Mar 2023 12:56:26 +0000
Message-ID: <222468.c1482754667@nixpkgs.nixlore.dev>
In-Reply-To: <222468@nixpkgs.nixlore.dev>
References: <222468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222468#issuecomment-1482754667
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @fabaff!
Pytorch wheels are [built with MKL BLAS](https://github.com/pytorch/pytorch/actions/runs/4337823562/jobs/7574087583#step:14:305), which they [download](https://github.com/pytorch/builder/blob/a007fbcc97b6f02a777104d6e0e94c80f3d2d41e/common/install_mkl.sh#L10) from the "intel" channel in anaconda: the license they specify there is [Intel Simplified Software License](https://www.intel.com/content/dam/develop/external/us/en/documents/pdf/intel-simplified-software-license.pdf), which in nixpkgs goes as unfree:

```bash
❯ nix eval nixpkgs#lib.licenses.issl.free
false
```

Not only unfree, MKL is not open source: it's just headers and pre-built static archives.
The same goes for CUDA: NVIDIA only ships pre-built binaries, together with some glue code.
