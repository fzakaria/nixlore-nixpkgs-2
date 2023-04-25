From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 25 Apr 2023 11:49:40 +0000
Message-ID: <227420.c1521654657@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#issuecomment-1521654657
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my environment of linux, the following compilation works with CUDA.
```
$ git rev-parse HEAD
d714880c1774c00d74fd88972be4c1fdc2185385
$ cat << EOF | nix-shell torch-shell.nix --command "python -"
import torch

def foo(x, y):
    a = torch.sin(x)
    b = torch.cos(x)
    return a + b


opt_foo1 = torch.compile(foo)
print(opt_foo1(torch.randn(5, 5), torch.randn(5, 5)))

print(
    opt_foo1(torch.randn(5, 5, device="cuda"), torch.randn(5, 5, device="cuda"))
)
EOF
tensor([[-0.6015,  1.3987, -0.4460, -0.3008,  0.1029],
        [-0.0233,  0.4492,  0.4009,  1.4012,  0.4370],
        [ 1.2981,  0.5689,  1.1468,  1.3874,  1.3806],
        [ 0.9503, -0.7348, -0.1509,  0.5130,  1.2885],
        [ 1.2164,  1.3547,  1.4140,  1.4097,  0.9404]])
tensor([[ 0.9201,  0.0469,  0.9832,  1.2646,  1.3479],
        [ 1.2710,  1.3118,  1.0750, -0.3330,  1.1470],
        [-0.9825, -0.0630,  1.4084, -1.4142,  1.3304],
        [ 1.3824,  0.6704, -0.0745,  1.0180,  1.1098],
        [ 1.3521,  0.5555,  0.5231, -0.9637,  0.5527]], device='cuda:0')
```
