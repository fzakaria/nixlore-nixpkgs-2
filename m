From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Wed, 09 Sep 2020 07:25:18 +0000
Message-ID: <97401.c689363502@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-689363502
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `hardware.opengl.package`, which we could use to override system package. I guess if it works, we could add a module along the lines of the `amdgpu-pro` support, which would use `mesa_rocm` as the OpenGL package and could even add the ICD definition to `extraPackages`. But we should probably first test how well building mesa against the LLVM fork works. At least it builds ;).

I might have some time to look at this after work.
