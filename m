From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Thu, 12 Oct 2023 14:39:40 +0000
Message-ID: <257760.c1759745668@nixpkgs.nixlore.dev>
In-Reply-To: <257760@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1759745668
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the effort, is there a reason that there is no opencl option (I think it should be supported and might be easier to setup on some devices than rocm and cuda), see 
https://github.com/jmorganca/ollama/issues/259
and https://github.com/ggerganov/llama.cpp
(or is it the default and I misunderstood something in the nixpkg as I dont see clblast or the likes).

Additionally I tested the the compiled binary with and without rocmSupport`(ollama.override { llama-cpp = (llama-cpp.override {rocmSupport = true;}); })`
 and while both seem to build and start the server, when running a model I get "Error: failed to start a llama runner" and in the serve logs I see
```
2023/10/12 15:33:49 llama.go:316: starting llama runner
2023/10/12 15:33:49 llama.go:352: waiting for llama runner to start responding
{"timestamp":1697117629,"level":"WARNING","function":"server_params_parse","line":887,"message":"Not compiled with GPU offload support, --n-gpu-layers option will be ignored. See main README.md for information on enabling GPU BLAS support","n_gpu_layers":-1}
error: unknown argument: --gqa
usage: /nix/store/srlrbyrfs3kjfiaacnv2nfni7yjf8vcb-llama-cpp-2023-10-11/bin/llama-cpp-server [options]

options:
  -h, --help            show this help message and exit
  -v, --verbose         verbose output (default: disabled)
  -t N, --threads N     number of threads to use during computation (default: 8)
  -c N, --ctx-size N    size of the prompt context (default: 512)
  --rope-freq-base N    RoPE base frequency (default: loaded from model)
  --rope-freq-scale N   RoPE frequency scaling factor (default: loaded from model)
  -b N, --batch-size N  batch size for prompt processing (default: 512)
  --memory-f32          use f32 instead of f16 for memory key+value (default: disabled)
                        not recommended: doubles context memory required and no measurable increase in quality
  --mlock               force system to keep model in RAM rather than swapping or compressing
  --no-mmap             do not memory-map model (slower load but may reduce pageouts if not using mlock)
  --numa                attempt optimizations that help on some NUMA systems
  -m FNAME, --model FNAME
                        model path (default: models/7B/ggml-model-f16.gguf)
  -a ALIAS, --alias ALIAS
                        set an alias for the model, will be added as `model` field in completion response
  --lora FNAME          apply LoRA adapter (implies --no-mmap)
  --lora-base FNAME     optional model to use as a base for the layers modified by the LoRA adapter
  --host                ip address to listen (default  (default: 127.0.0.1)
  --port PORT           port to listen (default  (default: 8080)
  --path PUBLIC_PATH    path from which to serve static files (default examples/server/public)
  -to N, --timeout N    server read/write timeout in seconds (default: 600)
  --embedding           enable embedding vector output (default: disabled)

2023/10/12 15:33:49 llama.go:326: llama runner exited with error: exit status 1
2023/10/12 15:33:50 llama.go:333: error starting llama runner: llama runner process has terminated
[GIN] 2023/10/12 - 15:33:50 | 500 |  200.926851ms |       127.0.0.1 | POST     "/api/generate"
```
With the version in nixpkgs/master it works (though without the option for gpu support)
