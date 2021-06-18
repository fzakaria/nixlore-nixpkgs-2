From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflowWithCuda fails to detect GPU
Date: Fri, 18 Jun 2021 10:07:02 +0000
Message-ID: <127329.c863923061@nixpkgs.nixlore.dev>
In-Reply-To: <127329@nixpkgs.nixlore.dev>
References: <127329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127329#issuecomment-863923061
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2021-06-18 17:29:25.294458: W tensorflow/stream_executor/platform/default/dso_loader.cc:60] Could not load dynamic library 'libcuda.so.1'; dlerror: libcuda.so.1: cannot open shared object file: No such file or directory
```

`libcuda.so.1` is part of the NVIDIA driver and is global state in NixOS through `/run/opengl` (by adding the `nvidia` driver to the NixOS configuration). I see that you are using CentOS 7 here, which (obviously) does not provide `/run/opengl`, so you need to make `libcuda.so.1` available through some other means (e.g. `LD_LIBRARY_PATH`, `LD_PRELOAD`, or nixGL).

This is not a bug in the `tensorflow` derivation, but intended behavior. If we would add a dependency so that `libcuda.so.1` could be resolved, then the `tensorflow` derivation would become dependent on the NVIDIA driver package and updating the driver (or kernel) would require rebuilding `tensorflow`.
