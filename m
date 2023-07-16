From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: pytorch on darwin with GPU (MPS) support
Date: Sun, 16 Jul 2023 22:51:19 +0000
Message-ID: <243868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243868
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Not sure if this is a "packaging request" but didn't seem like a bug report, just wanted a tracking issue, I might try to hack on this eventually.

Pytorch on aarch64-darwin now supports GPU:

https://pytorch.org/docs/stable/notes/mps.html

The [currently packaged pytorch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/torch/default.nix) runs but doesn't use my Mac's GPU:

```
$ nix-shell -p 'python3.withPackages (ps: with ps; [ pytorch ])' --command "python -c 'import torch; print(torch.backends.mps.is_available())'"
False
```

In contrast, using the pytorch-provided wheel:

```console
$ python3 -m venv .venv && source ./.venv/bin/activate
$ pip install https://files.pythonhosted.org/packages/85/68/f901437d3e3ef6fe97adb1f372479626d994185b8fa06803f5bdf3bb90fd/torch-2.0.1-cp311-none-macosx_11_0_arm64.whl
$ python -c 'import torch; print(torch.backends.mps.is_available())'
True
```

**Metadata**

* homepage URL: https://pytorch.org/
* source URL: https://github.com/pytorch/pytorch
* license: bsd3 https://github.com/pytorch/pytorch/blob/main/LICENSE
* platforms: darwin

cc @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243868
