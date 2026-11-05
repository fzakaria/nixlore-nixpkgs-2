From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nccl: verify static NCCL detection via CMake functions as expected
Date: Thu, 05 Nov 2026 04:05:38 +0000
Message-ID: <255876.c6649380554@nixpkgs.nixlore.dev>
In-Reply-To: <255876@nixpkgs.nixlore.dev>
References: <255876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255876#issuecomment-6649380554
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue is solved

```bash
$ nix-build -E '(import ./. { config = { allowUnfree = true; cudaSupport = true; }; }).python3.withPackages (ps: [ (ps.torch.override { useStaticNccl = true; }) ])'
/nix/store/y394d7yicg3d84kqsp42rlw6vd8d34nq-python3-3.14.8-env

$ ./result/bin/python -c 'import torch; print(torch.__version__, torch.cuda.nccl.version())'
/home/reap/Desktop/nixpkgs/result/lib/python3.14/site-packages/torch/_subclasses/functional_tensor.py:368: UserWarning: Failed to initialize NumPy: No module named 'numpy' (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:84.)
  cpu = _conversion_method_template(device=torch.device("cpu"))
2.14.1 (2, 32, 3)

$ ./result/bin/python -c 'import torch; t=[torch.ones(4,device="cuda")]; torch.cuda.nccl.all_reduce(t); print(torch.cuda.get_device_name(0), t[0].tolist())'
/home/reap/Desktop/nixpkgs/result/lib/python3.14/site-packages/torch/_subclasses/functional_tensor.py:368: UserWarning: Failed to initialize NumPy: No module named 'numpy' (Triggered internally at /build/pytorch/torch/csrc/utils/tensor_numpy.cpp:84.)
  cpu = _conversion_method_template(device=torch.device("cpu"))
NVIDIA RTX 4000 SFF Ada Generation [1.0, 1.0, 1.0, 1.0]
```
