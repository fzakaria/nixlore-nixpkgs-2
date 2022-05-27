From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.types: types like attrsOf and listOf doesn't check its elements
Date: Fri, 27 May 2022 23:29:20 +0000
Message-ID: <175042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175042
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While doing experiments for a proof of concept I realized a bug that happens on the check function of some type functions.

It just checks if the root element is an attrset or a list but not if the elements are the type it says it is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `(lib.types.attrsOf lib.types.str).check {a = 2;}`
2. Realises it returns true

### Expected behavior
False because there are numbers instead of strings in the attr.

### Additional context
Realized that this is intentional and added by https://github.com/NixOS/nixpkgs/blame/0e6478f4208e18c8af819d305db3bf1403d3c148/lib/types.nix#L430

I sent this issue anyway to keep as a reference if anyone else stumbles with this as I did.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@acer-nix ~ 0$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/store/a7vqg16mrzq49vb6j7i3ry0i49i24rvf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175042
