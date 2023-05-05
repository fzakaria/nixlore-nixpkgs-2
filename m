From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUDA not available unexpectedly (WSL / Ubuntu / pytorchWithCuda)
Date: Fri, 05 May 2023 21:50:49 +0000
Message-ID: <230214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230214
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I enter a shell with `pytorchWithCuda`, torch reports that cuda is not available, even though it should be. 

### Steps To Reproduce

With the flake below, you can see that CUDA support is not available:

```
$ nix run .#test_torch
torch.cuda.is_available:
False
```

here is the flake:

```
{
  description = "A flake to test pytorch with CUDA support";

  inputs.nixpkgs.url = "nixpkgs/release-22.11";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  nixConfig = {
    bash-prompt-prefix = "develop >";
  };

  outputs = { self, nixpkgs, flake-utils }: 
    let
      systems = flake-utils.lib.defaultSystems;
    in
      flake-utils.lib.eachSystem systems (system: 
        let 
          pkgs = (import nixpkgs {
            inherit system; 
            config.allowUnfree = true; 
          });
          torchWithCuda = pkgs.python3.withPackages (ps: [ pkgs.python3 ps.pytorchWithCuda]);
          testTorch = pkgs.writeScriptBin 
            "test_torch"
            ''
              ${torchWithCuda}/bin/python -c "
import torch 

print(\"torch.cuda.is_available:\") 
print(torch.cuda.is_available())
            "'';
        in 
          { 
              defaultPackage = torchWithCuda;
              apps = {
                test_torch = {
                  type = "app";
                  program = "${testTorch}/bin/test_torch";
                };
               
              };
              packages = {
                stable = torchWithCuda;
              };
          }
      );
}
```
 
### Expected behavior
I would expect `torch.cuda.is_available()` to return True. On the same system, `nvidia-smi` (installed wihtout nix) shows I have a GPU available. I'm running Ubuntu on WSL2 (Windows 11):

```
$ nvidia-smi
Fri May  5 12:43:54 2023
+---------------------------------------------------------------------------------------+
| NVIDIA-SMI 530.47                 Driver Version: 531.68       CUDA Version: 12.1     |
|-----------------------------------------+----------------------+----------------------+
| GPU  Name                  Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf            Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|                                         |                      |               MIG M. |
|=========================================+======================+======================|
|   0  NVIDIA GeForce RTX 3090         On | 00000000:09:00.0  On |                  N/A |
|  0%   42C    P8               23W / 350W|   2065MiB / 24576MiB |     11%      Default |
|                                         |                      |                  N/A |
+-----------------------------------------+----------------------+----------------------+

+---------------------------------------------------------------------------------------+
| Processes:                                                                            |
|  GPU   GI   CI        PID   Type   Process name                            GPU Memory |
|        ID   ID                                                             Usage      |
|=======================================================================================|
|  No running processes found                                                           |
+---------------------------------------------------------------------------------------+
``` 

Similarly, when I install `pytorch` via `pip`, `torch.cuda.is_available()` returns `True`.

### Additional context
Here is the flake.lock and flake.nix files (repeated above). In order to upload I had to attach a `.txt` suffix.

[flake.nix.txt](https://github.com/NixOS/nixpkgs/files/11410034/flake.nix.txt)
[flake.lock.txt](https://github.com/NixOS/nixpkgs/files/11410035/flake.lock.txt)

I would love to get this working via nix and submit a fix back!

### Notify maintainers

@NixOS/cuda-maintainers 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, Ubuntu, 20.04 LTS (Focal Fossa), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(m4dc4p): `"nixpkgs-23.05pre480077.44f30edf566"`
 - nixpkgs: `/home/m4dc4p/.nix-defexpr/channels/nixpkgs`
 - ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230214
