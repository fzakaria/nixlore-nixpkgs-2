From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vllm: init at 0.3.1
Date: Sun, 31 Dec 2023 22:49:12 +0000
Message-ID: <250927.c1873049880@nixpkgs.nixlore.dev>
In-Reply-To: <250927@nixpkgs.nixlore.dev>
References: <250927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250927#issuecomment-1873049880
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge just in case you have seen the failures, I'm now getting 
```
copying vllm/model_executor/models/aquila.py -> build/lib.linux-x86_64-cpython-310
vllm> copying vllm/model_executor/models/gpt_j.py -> build/lib.linux-x86_64-cpython-310/
vllm> copying vllm/model_executor/models/mistral.py -> build/lib.linux-x86_64-cpython-31
vllm> creating build/lib.linux-x86_64-cpython-310/vllm/model_executor/layers/quantizatio
vllm> copying vllm/model_executor/layers/quantization/__init__.py -> build/lib.linux-x86
vllm> copying vllm/model_executor/layers/quantization/awq.py -> build/lib.linux-x86_64-c
vllm> copying vllm/model_executor/layers/quantization/gptq.py -> build/lib.linux-x86_64-
vllm> copying vllm/model_executor/layers/quantization/base_config.py -> build/lib.linux-
vllm> copying vllm/model_executor/layers/quantization/squeezellm.py -> build/lib.linux-x
vllm> creating build/lib.linux-x86_64-cpython-310/vllm/entrypoints/openai
vllm> copying vllm/entrypoints/openai/protocol.py -> build/lib.linux-x86_64-cpython-310/
vllm> copying vllm/entrypoints/openai/__init__.py -> build/lib.linux-x86_64-cpython-310/
vllm> copying vllm/entrypoints/openai/api_server.py -> build/lib.linux-x86_64-cpython-31
vllm> creating build/lib.linux-x86_64-cpython-310/vllm/transformers_utils/configs
vllm> copying vllm/transformers_utils/configs/falcon.py -> build/lib.linux-x86_64-cpytho
vllm> copying vllm/transformers_utils/configs/__init__.py -> build/lib.linux-x86_64-cpyt
vllm> copying vllm/transformers_utils/configs/qwen.py -> build/lib.linux-x86_64-cpython-
vllm> copying vllm/transformers_utils/configs/baichuan.py -> build/lib.linux-x86_64-cpyt
vllm> copying vllm/transformers_utils/configs/yi.py -> build/lib.linux-x86_64-cpython-31
vllm> copying vllm/transformers_utils/configs/chatglm.py -> build/lib.linux-x86_64-cpyth
vllm> copying vllm/transformers_utils/configs/aquila.py -> build/lib.linux-x86_64-cpytho
vllm> copying vllm/transformers_utils/configs/mpt.py -> build/lib.linux-x86_64-cpython-3
vllm> creating build/lib.linux-x86_64-cpython-310/vllm/transformers_utils/tokenizers
vllm> copying vllm/transformers_utils/tokenizers/baichuan.py -> build/lib.linux-x86_64-c
vllm> copying vllm/transformers_utils/tokenizers/__init__.py -> build/lib.linux-x86_64-c
vllm> copying vllm/py.typed -> build/lib.linux-x86_64-cpython-310/vllm
vllm> running build_ext
vllm> /nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.2/lib/python3.10/
vllm>   warnings.warn(f'There are no {compiler_name} version bounds defined for CUDA ver
vllm> building 'vllm._C' extension
vllm> creating /build/source/build/temp.linux-x86_64-cpython-310
vllm> creating /build/source/build/temp.linux-x86_64-cpython-310/csrc
vllm> creating /build/source/build/temp.linux-x86_64-cpython-310/csrc/attention
vllm> creating /build/source/build/temp.linux-x86_64-cpython-310/csrc/quantization
vllm> creating /build/source/build/temp.linux-x86_64-cpython-310/csrc/quantization/awq
vllm> creating /build/source/build/temp.linux-x86_64-cpython-310/csrc/quantization/gptq
vllm> creating /build/source/build/temp.linux-x86_64-cpython-310/csrc/quantization/squee
vllm> Emitting ninja build file /build/source/build/temp.linux-x86_64-cpython-310/build.
ninja...
vllm> Compiling objects...
vllm> Allowing ninja to set a default number of workers... (overridable by setting the e
nvironment variable MAX_JOBS=N)
vllm> [1/10] /nix/store/inx3laxlhl3ji57g6fbd7l5bx1kzh3v6-cuda_nvcc-11.8.89/bin/nvcc  -I/
nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.2/lib/python3.10/site-pa
ckages/torch/include -I/nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.
2/lib/python3.10/site-packages/torch/include/torch/csrc/api/include -I/nix/store/yl1m6xa
vllm> [2/10] /nix/store/inx3laxlhl3ji57g6fbd7l5bx1kzh3v6-cuda_nvcc-11.8.89/bin/nvcc  -I/
nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.2/lib/python3.10/site-pa
ckages/torch/include -I/nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.
2/lib/python3.10/site-packages/torch/include/torch/csrc/api/include -I/nix/store/yl1m6xa
vllm> FAILED: /build/source/build/temp.linux-x86_64-cpython-310/csrc/attention/attention
vllm> /nix/store/inx3laxlhl3ji57g6fbd7l5bx1kzh3v6-cuda_nvcc-11.8.89/bin/nvcc  -I/nix/sto
vllm> error   : 'cicc' died due to signal 9 (Kill signal)
vllm> [3/10] /nix/store/inx3laxlhl3ji57g6fbd7l5bx1kzh3v6-cuda_nvcc-11.8.89/bin/nvcc  -I/
nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.2/lib/python3.10/site-pa
ckages/torch/include -I/nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.
2/lib/python3.10/site-packages/torch/include/torch/csrc/api/include -I/nix/store/yl1m6xa
vllm> FAILED: /build/source/build/temp.linux-x86_64-cpython-310/csrc/quantization/gptq/q
_gemm.o
vllm> /nix/store/inx3laxlhl3ji57g6fbd7l5bx1kzh3v6-cuda_nvcc-11.8.89/bin/nvcc  -I/nix/sto
re/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.2/lib/python3.10/site-packages/torch/include -I/nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.2/lib/python3.10/site-packages/torch/include/torch/csrc/api/include -I/nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.2/lib/python3.10/site-packages/torch/include/TH -I/nix/store/yl1m6xayfhyg5v18wv75fk5cz3di90cj-python3.10-torch-2.1.2/lib/python3.10/site-packages/torch/include/THC -I/nix/store/inx3laxlhl3ji57g6fbd7l5bx1kzh3v6-cuda_nvcc-11.8.89/include -I/nix/store/l8d6q4y9cvp2d5qf2sxxj072668bfcjr-python3-3.10.13/include/python3.10 -c -c /build/source/csrc/quantization/gptq/q_gemm.cu -o /build/source/build/temp.linux-x86_64-cpython-310/csrc/quantization/gptq/q_gemm.o -D__CUDA_NO_HALF_OPERATORS__ -D__CUDA_NO_HALF_CONVERSIONS__ -D__CUDA_NO_BFLOAT16_CONVERSIONS__ -D__CUDA_NO_HALF2_OPERATORS__ --expt-relaxed-constexpr --compiler-options ''"'"'-fPIC'"'"'' -O2 -std=c++17 -D_GLIBCXX_USE_CXX11_ABI=1 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_75,code=sm_75 -gencode arch=compute_70,code=sm_70 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_90,code=sm_90 -gencode arch=compute_89,code=sm_89 --threads 8 -DTORCH_API_INCLUDE_EXTENSION_H '-DPYBIND11_COMPILER_TYPE="_gcc"' '-DPYBIND11_STDLIB="_libstdcpp"' '-DPYBIND11_BUILD_ABI="_cxxabi1017"' -DTORCH_EXTENSION_NAME=_C -D_GLIBCXX_USE_CXX11_ABI=1 -ccbin gcc
vllm> error   : 'cicc' died due to signal 9 (Kill signal)
vllm> error   : 'cicc' died due to signal 9 (Kill signal)
vllm> error   : 'cicc' died due to signal 9 (Kill signal)
vllm> error   : 'cicc' died due to signal 9 (Kill signal)
vllm> error   : 'cicc' died due to signal 9 (Kill signal)
```
it looks like the system is out of memory, but I have 64Gb, so not sure why this is happening.
(no worries if you don't have any idea, just pinging you in case).
