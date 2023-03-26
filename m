From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: prefix version with commit-
Date: Sun, 26 Mar 2023 22:46:31 +0000
Message-ID: <223310.c1484248067@nixpkgs.nixlore.dev>
In-Reply-To: <223310@nixpkgs.nixlore.dev>
References: <223310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223310#issuecomment-1484248067
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes diffing two nixos systems less noisy

Are you using nvd? because I'm not sure that this fixes the issue

```python
import re

# https://gitlab.com/khumba/nvd/-/blob/83020265455d858ffffbbae07c2a53ff17c2388a/src/nvd#L97
regex = re.compile(r"^/nix/store/[a-z0-9]+-(.+?)(-([0-9].*?))?(\.drv)?$")


def print_match(path):
    match = regex.search(path)
    assert match is not None
    print(f"pname: {match.group(1)}")
    print(f"version: {match.group(3)}")


print("before")
print_match("/nix/store/ahzmdp22rw6pb34dan6nhjg66dshbk1y-rust-grammar-fbf9e50")
print("after")
print_match("/nix/store/gikljmhwa5q3h918bqr53qvfj1x2bg3j-rust-grammar-commit-fbf9e50")
```

```
before
pname: rust-grammar-fbf9e50
version: None
after
pname: rust-grammar-commit-fbf9e50
version: None
```
