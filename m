From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Wed, 28 Sep 2022 12:49:22 +0000
Message-ID: <189028.c1260857317@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1260857317
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage 

There's the line `1679` in `pynvml.py` that @ FRidh mentioned:
```python
                         nvmlLib = CDLL("libnvidia-ml.so.1")
```

If you run this on NixOS it's going to fail with `OSError`, because the directory with `libnvidia-ml.so.1` won't be in the search path list. I suggest we catch this error and re-try with this library's absolute path. This library seems to be driver-specific (like `libcuda.so`), so instead of a path in `/nix/store` we probably should use a path in `/run/opengl-driver/lib`, deployed by NixOS at runtime
