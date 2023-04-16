From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support both ref & rev in flake input url
Date: Sun, 16 Apr 2023 02:35:46 +0000
Message-ID: <226389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226389
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently when I try to use both `ref` and `ref` in flake input url I get:

```
error: URL 'github:ipetkov/crane?ref=v0.12.1&rev=445a3d222947632b5593112bb817850e8a9cf737' contains both a commit hash and a branch/tag name v0.12.1 445a3d222947632b5593112bb817850e8a9cf737
```


### Steps To Reproduce

Use an flake input url that has both `ref` and `rev` (that point at the same commit).

### Expected behavior

I think it should be supported. `nix` should just verify that that `ref` is still pointing at that `rev`.

`rev` is for pinning to a hash for security/reliability, while `ref` is for letting humans reading the code know which release version is it. One could put the `ref` in a comment, but then there's nothing to make sure it's not incorrect.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226389
