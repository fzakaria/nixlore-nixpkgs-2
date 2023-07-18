From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: redist packages lack .override
Date: Tue, 18 Jul 2023 01:23:06 +0000
Message-ID: <244082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244082
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/782e0b5d1efe7453391b7af7386a35b63da7a346/pkgs/development/compilers/cudatoolkit/redist/extension.nix#L22 only makes the `pname: attrs: ...` lambda overridable, not the final derivation:
```
❯ nix eval nixpkgs#cudaPackages.cuda_cudart.overrid<TAB>
nixpkgs#cudaPackages.cuda_cudart.overrideAttrs
❯ # Expected: .override
```
A fix would be something like: https://github.com/SomeoneSerge/nixpkgs/commit/b3502169bdd4cd5bd1d6170e29abe169a196d867

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244082
