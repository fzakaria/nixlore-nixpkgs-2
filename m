From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Mon, 29 May 2023 17:33:12 +0000
Message-ID: <105038.c1567373293@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-1567373293
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like this can be closed, and I asked someone in the macOS room on matrix to confirm:

> **abathur**
> can anyone on big sur or newer confirm that running the command below yields similar output?
> ```console
> $ nix-shell -p python39 --run "python -c 'import ctypes.util; print(ctypes.util.find_library(\"c\"))'"
> /usr/lib/libc.dylib
> ```
> 
> **Zhaofeng Li**
> Yes, both aarch64-darwin (/nix/store/qb1zy7p74iyzlzj1wz31f7qc9j8ii8vs-python3-3.9.14) and x86_64-darwin (/nix/store/lvswy3rril3p9qzxsa3msfdm35zwwh5g-python3-3.9.16) yielded the same for me
> The ARM one is on Ventura 13.5 beta, and X86 one is Ventura 13.4

Happy to reopen if I'm mistaken.
