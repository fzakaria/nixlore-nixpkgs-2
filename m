From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vllm: init at 0.3.1
Date: Wed, 23 Aug 2023 09:55:40 +0000
Message-ID: <250927.c1689656921@nixpkgs.nixlore.dev>
In-Reply-To: <250927@nixpkgs.nixlore.dev>
References: <250927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250927#issuecomment-1689656921
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium this is dependent on https://github.com/NixOS/nixpkgs/pull/250930
but even after applying that PR, I'm still getting some cryptic error
```
vllm>   creating build/lib.linux-x86_64-cpython-310/vllm/model_executor/models
vllm>   copying vllm/model_executor/models/gpt_neox.py -> build/lib.linux-x86_64-cpython
vllm>   copying vllm/model_executor/models/__init__.py -> build/lib.linux-x86_64-cpython
vllm>   copying vllm/model_executor/models/gpt_j.py -> build/lib.linux-x86_64-cpython-31
vllm>   copying vllm/model_executor/models/opt.py -> build/lib.linux-x86_64-cpython-310/
vllm>   copying vllm/model_executor/models/baichuan.py -> build/lib.linux-x86_64-cpython
vllm>   copying vllm/model_executor/models/falcon.py -> build/lib.linux-x86_64-cpython-3
vllm>   copying vllm/model_executor/models/gpt_bigcode.py -> build/lib.linux-x86_64-cpyt
vllm>   copying vllm/model_executor/models/bloom.py -> build/lib.linux-x86_64-cpython-31
vllm>   copying vllm/model_executor/models/llama.py -> build/lib.linux-x86_64-cpython-31
vllm>   copying vllm/model_executor/models/mpt.py -> build/lib.linux-x86_64-cpython-310/
vllm>   copying vllm/model_executor/models/gpt2.py -> build/lib.linux-x86_64-cpython-310
vllm>   creating build/lib.linux-x86_64-cpython-310/vllm/model_executor/layers
vllm>   copying vllm/model_executor/layers/sampler.py -> build/lib.linux-x86_64-cpython-
vllm>   copying vllm/model_executor/layers/activation.py -> build/lib.linux-x86_64-cpyth
vllm>   copying vllm/model_executor/layers/__init__.py -> build/lib.linux-x86_64-cpython
vllm>   copying vllm/model_executor/layers/layernorm.py -> build/lib.linux-x86_64-cpytho
vllm>   copying vllm/model_executor/layers/attention.py -> build/lib.linux-x86_64-cpytho
vllm>   creating build/lib.linux-x86_64-cpython-310/vllm/model_executor/parallel_utils/t
vllm>   copying vllm/model_executor/parallel_utils/tensor_parallel/layers.py -> build/li
vllm>   copying vllm/model_executor/parallel_utils/tensor_parallel/random.py -> build/li
vllm>   copying vllm/model_executor/parallel_utils/tensor_parallel/mappings.py -> build/
vllm>   copying vllm/model_executor/parallel_utils/tensor_parallel/__init__.py -> build/
vllm>   copying vllm/model_executor/parallel_utils/tensor_parallel/utils.py -> build/lib
vllm>   creating build/lib.linux-x86_64-cpython-310/vllm/transformers_utils/configs
vllm>   copying vllm/transformers_utils/configs/__init__.py -> build/lib.linux-x86_64-cp
vllm>   copying vllm/transformers_utils/configs/baichuan.py -> build/lib.linux-x86_64-cp
vllm>   copying vllm/transformers_utils/configs/mpt.py -> build/lib.linux-x86_64-cpython
vllm>   copying vllm/transformers_utils/configs/falcon.py -> build/lib.linux-x86_64-cpyt
vllm>   running build_ext
vllm>   Traceback (most recent call last):
vllm>     File "/nix/store/gxb4vyiqip38lzhjsa2ijhb3wjf4sp4b-python3.10-pip-23.0.1/lib/py
vllm>       main()
vllm>     File "/nix/store/gxb4vyiqip38lzhjsa2ijhb3wjf4sp4b-python3.10-pip-23.0.1/lib/py
vllm>       json_out['return_val'] = hook(**hook_input['kwargs'])
vllm>     File "/nix/store/gxb4vyiqip38lzhjsa2ijhb3wjf4sp4b-python3.10-pip-23.0.1/lib/py
vllm>       return _build_backend().build_wheel(wheel_directory, config_settings,
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       return self._build_with_temp_dir(['bdist_wheel'], '.whl',
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       self.run_setup()
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       exec(code, locals())
vllm>     File "<string>", line 145, in <module>
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       return distutils.core.setup(**attrs)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       return run_commands(dist)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       dist.run_commands()
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       self.run_command(cmd)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       super().run_command(command)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       cmd_obj.run()
vllm>     File "/nix/store/c5z77bbj1c29v2krdigm7s38yd3n4kf2-python3.10-wheel-0.38.4/lib/
vllm>       self.run_command("build")
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       self.distribution.run_command(command)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       super().run_command(command)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       cmd_obj.run()
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       self.run_command(cmd_name)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       self.distribution.run_command(command)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       super().run_command(command)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       cmd_obj.run()
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       _build_ext.run(self)
vllm>     File "/nix/store/sza2nqghjqm9q6jy7bbyd71i7h3x53vk-python3.10-cython-0.29.36/li
vllm>       _build_ext.build_ext.run(self)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0
vllm>       self.build_extensions()
vllm>     File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/p
vllm>       _check_cuda_version(compiler_name, compiler_version)
vllm>     File "/nix/store/s32f5jgq9mxfd0l7y7kawxxj7yv258pk-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/cpp_extension.py", line 383, in _check_cuda_version
vllm>       torch_cuda_version = packaging.version.parse(torch.version.cuda)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/pkg_resources/_vendor/packaging/version.py", line 52, in parse
vllm>       return Version(version)
vllm>     File "/nix/store/fhy4qq6d1xkcxybf0q63b0ryszxj74sm-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/pkg_resources/_vendor/packaging/version.py", line 195, in __init__
vllm>       match = self._regex.search(version)
vllm>   TypeError: expected string or bytes-like object
vllm>   error: subprocess-exited-with-error
vllm>
```
just in case you've seen this.
Admittedly I have no idea what I'm doing with the CUDA_HOME param.
