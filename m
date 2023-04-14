From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Fri, 14 Apr 2023 15:16:37 +0000
Message-ID: <224927.c1508772997@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1508772997
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Mathematica: this one always fails. it needs something to be pre-existing in nix store.
* nvidia_driver: IIUC this one should be marked broken... not sure why it's still being built?

jaxlib is failing for a fun reason... possibly symlink related?
```
[31m[1mERROR: [0m/build/output/external/local_config_cuda/cuda/BUILD:238:8: Executing genrule @local_config_cuda//cuda:cuda-include failed: (Exit 1): bash failed: error executing command /nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash -c ... (remaining 1 argument skipped)
cp: cannot stat '/nix/store/9qq3m2yz993isi7wr9gyfr407afpq311-cudatoolkit-11.8.0-merged/include/./include': No such file or directory
```

coda-samples is also failing for an interesting reason:
```
/nix/store/l2a97mc8jpjlfgk90y629189i8hv2ixl-cudatoolkit-11.8.0/include/crt/host_config.h:132:2: error: #error -- unsupported GNU version! gcc versions later than 11 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
  132 | #error -- unsupported GNU version! gcc versions later than 11 are not supported! The nvcc flag '-allow-unsupported-compiler' can be used to override this version check; however, using an unsupported host compiler may cause compilation failure or incorrect run time execution. Use at your own risk.
      |  ^~~~~
```
I was not previously aware of the `-allow-unsupported-compiler` flag in nvcc.
