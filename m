From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.autoAddOpenGLRunpathHook: don't skip shared libraries
Date: Tue, 22 Aug 2023 00:53:43 +0000
Message-ID: <250639.c1687253499@nixpkgs.nixlore.dev>
In-Reply-To: <250639@nixpkgs.nixlore.dev>
References: <250639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250639#issuecomment-1687253499
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked for me!

Using `nix-cuda-test` with commit 3074628f4a0ece4928e032f9e2f2f1307b6ed22d: https://github.com/ConnorBaker/nix-cuda-test/tree/3074628f4a0ece4928e032f9e2f2f1307b6ed22d.

The parent commit of the PR change which caused the breakage works as expected:

```console
[connorbaker@nixos-desktop:~/nix-cuda-test]$ nix run .#torch-cuda-is-available --override-input nixpkgs github:nixos/nixpkgs/6a830314d4da9242e61a485f050d4fe6c4d1dba6
warning: Git tree '/home/connorbaker/nix-cuda-test' is dirty
warning: not writing modified lock file of flake 'git+file:///home/connorbaker/nix-cuda-test':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/cf795c35039b544a66a29a9ad3cd4d37bd1d6cb3' (2023-08-21)
  → 'github:nixos/nixpkgs/6a830314d4da9242e61a485f050d4fe6c4d1dba6' (2023-07-27)
True
```

The change which broke things is broke as expected:

```console
[connorbaker@nixos-desktop:~/nix-cuda-test]$ nix run .#torch-cuda-is-available --override-input nixpkgs github:nixos/nixpkgs/03e72e46cbbde146046bbc85fca41e90bcebad57
warning: Git tree '/home/connorbaker/nix-cuda-test' is dirty
warning: not writing modified lock file of flake 'git+file:///home/connorbaker/nix-cuda-test':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/cf795c35039b544a66a29a9ad3cd4d37bd1d6cb3' (2023-08-21)
  → 'github:nixos/nixpkgs/03e72e46cbbde146046bbc85fca41e90bcebad57' (2023-08-06)
False
```

And with this PR, it's fixed again!

```console
[connorbaker@nixos-desktop:~/nix-cuda-test]$ nix run .#torch-cuda-is-available --override-input nixpkgs github:nixos/nixpkgs/065f90d25c2265f6daf2fe2ba4c56c579eba3d48
warning: Git tree '/home/connorbaker/nix-cuda-test' is dirty
warning: not writing modified lock file of flake 'git+file:///home/connorbaker/nix-cuda-test':
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/cf795c35039b544a66a29a9ad3cd4d37bd1d6cb3' (2023-08-21)
  → 'github:nixos/nixpkgs/065f90d25c2265f6daf2fe2ba4c56c579eba3d48' (2023-08-22)
True
```
