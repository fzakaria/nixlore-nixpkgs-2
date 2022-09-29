From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Thu, 29 Sep 2022 11:23:55 +0000
Message-ID: <189028.c1262140735@nixpkgs.nixlore.dev>
In-Reply-To: <189028@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#issuecomment-1262140735
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

✅  Tested the runtime with

```nix
# shell.nix
let
  nixpkgs = builtins.getFlake github:GaetanLepage/nixpkgs/nvidia-ml-py;
  pkgs = import nixpkgs { config.cudaSupport = true; config.allowUnfree = true; };
  py = pkgs.python3.withPackages (ps: with ps; [
    nvidia-ml-py
  ]);
in
with pkgs;
mkShell {
  packages = [ py ];
}
```

and 

```python
# test.py
import pynvml

if __name__ == "__main__":
    pynvml.nvmlInit()

    print(pynvml.nvmlSystemGetDriverVersion())

    n_devices = pynvml.nvmlDeviceGetCount()
    devices = [
        pynvml.nvmlDeviceGetName(pynvml.nvmlDeviceGetHandleByIndex(i))
        for i in range(n_devices)
    ]
    print(f"{n_devices} devices:")
    print("\n".join(devices))
```
