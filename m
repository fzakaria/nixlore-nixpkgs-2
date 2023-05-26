From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Fri, 26 May 2023 18:02:33 +0000
Message-ID: <225912.c1564739123@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1564739123
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this works! Cf. https://gist.github.com/SomeoneSerge/4832997ab09e4e71301e5469eec3066a

On a correctly configured builder, declaring an `expose-cuda` feature:

```console
❯ nix build --file with-cuda.nix python3Packages.pynvml.tests.testNvmlInit  -L
...
python3.10-pynvml> running install tests
python3.10-pynvml> enter: nvmlInit
python3.10-pynvml> pynvml.nvmlInit()=None
python3.10-pynvml> exit: nvmlInit
...
python3.10-pynvml> Check whether the following modules can be imported: pynvml pynvml.smi
```

A builder doesn't declare `expose-cuda`:

```console
❯ nix build --file with-my-cuda.nix python3Packages.pynvml.tests.testNvmlInit  -L --rebuild
error: a 'x86_64-linux' with features {expose-cuda} is required to build '/nix/store/94vw78sgh3y92bx3rmk62cdgg9nakkrx-python3.10-pynvml-11.5.0.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, ca-derivations, kvm, nixos-test}
```

Behaviour when `expose-cuda` is set but `/dev` mounts are misconfigured:

```console
❯ nix build --file with-cuda.nix python3Packages.pynvml.tests.testNvmlInit  -L
python3.10-pynvml> enter: nvmlInit
python3.10-pynvml> Driver Not Loaded
python3.10-pynvml> exit: nvmlInit
...
python3.10-pynvml> pynvml.nvml.NVMLError_Uninitialized: Uninitialized
```
