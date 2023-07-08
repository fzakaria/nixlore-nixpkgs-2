From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Sat, 08 Jul 2023 19:15:38 +0000
Message-ID: <233581.c1627470793@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1627470793
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * It's expected to: https://gitlab.kitware.com/cmake/cmake/-/issues/24663

Excellent! That's a great reference. So it's expected to work by making `CUDAToolkit_ROOT` a semicolon-delimited list of paths to the different redistributables?

I'm still a little unclear about the role `CMAKE_INSTALL_RPATH` plays (especially how it compares with adding paths to redistributables to `NVCC_APPEND_FLAGS`).

Do you know how recent these changes are? Some packages (like PyTorch) vendor their own copy of FindCUDAToolkit and use that instead of the one CMake provides.

> * Also, I don't know if this is helpful, but afaiu cuda language support and cudatoolkit libraries support are different things: https://gitlab.kitware.com/cmake/cmake/-/issues/24915.

Would this be a good use-case for the setup hook adding them to `propagatedBuildInputs`?
