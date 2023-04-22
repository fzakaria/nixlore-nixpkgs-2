From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 14:31:25 +0000
Message-ID: <227420.c1518673133@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#issuecomment-1518673133
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a `torch.compile` sanity-check to run after we're done migrating to `autoPatchelfHook`:
```console
❯ cat << EOF > torch-shell.nix
with import ./. { config.allowUnfree = true; };

mkShell {
  packages = [
    (python3.withPackages (ps: with ps; [
      torch-bin torchaudio-bin torchvision-bin
    ]))
  ];
}
EOF
❯ cat << EOF | nix-shell torch-shell.nix --command "python -"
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
```
Currently, the cpu version seems to work, and the cuda version needs to be taught to tell `ld` to look for `/run/opengl-driver/lib/libcuda.so`: `ld: cannot find -lcuda: No such file or directory`

We used https://github.com/NixOS/nixpkgs/pull/222273/files#diff-12d5872269fe05b4b44d02433ddaf5804f72b72ccda1c3b488d50684ba3cf889R128-R143 in the source-build, but it's ugly-ugly-ugly and we should open an issue upstream to make this configurable
