From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytorch / pytorch-bin behave diffrently wrt cuda
Date: Thu, 01 Sep 2022 23:02:48 +0000
Message-ID: <189372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189372
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
pytorch / pytorch-bin behave handle cuda differently

### Steps To Reproduce
Steps to reproduce the behavior:
`nix-shell -p python310Packages.pytorch --run 'python3 -c "import torch; print(torch.cuda.is_available())"'`
False
`nix-shell -p python310Packages.pytorch-bin --run 'python3 -c "import torch; print(torch.cuda.is_available())"'`
True

### Expected behavior
i would expect the same behavior
Ideally both would return True if cuda is supported

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[lizelive@l05:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.05 (Quokka), 22.05.2785.cc634d9aa08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189372
