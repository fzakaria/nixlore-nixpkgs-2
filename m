From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 05:03:06 +0000
Message-ID: <222273.c1480606066@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1480606066
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, `torch.compile` works, both on CPU and with CUDA
```bash
❯ cat << EOF > torch-shell.nix
with import ./with-my-cuda.nix;

(mkShell.override { stdenv = cudaPackages.backendStdenv; }) {
  packages = [
    (python3.withPackages (ps: with ps; [
      torch
      openai-triton
    ]))
  ];
}
EOF
❯ cat << EOF > torch-compile-tutorial-01.py
import torch

def foo(x, y):
    a = torch.sin(x)
    b = torch.cos(x)
    return a + b


opt_foo1 = torch.compile(foo)
print(opt_foo1(torch.randn(10, 10), torch.randn(10, 10)))

print(
    opt_foo1(torch.randn(10, 10, device="cuda"), torch.randn(10, 10, device="cuda"))
)
EOF
❯ nix-shell torch-shell.nix --command "python torch-compile-tutorial-01.py"
tensor([[...
]])
tensor([[...
]], device='cuda:0')
```
