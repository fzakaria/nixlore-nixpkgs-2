From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-bindgen does not have its shebang fixed
Date: Wed, 20 Jan 2021 10:11:37 +0000
Message-ID: <110126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110126
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `rust-bindgen` binary has a shebang mentioning `/usr/bin/env`.

**To Reproduce**
Steps to reproduce the behavior:

```
~/build/nixpkgs $ head -n1 $(nix-build -A pkgs.rust-bindgen)/bin/bindgen
#!/usr/bin/env bash
```

**Expected behavior**

This should have a shebang pinning a specific `bash`, so that the program works on systems without `/usr/bin/env`

**Notify maintainers**

@JohnTitor , @Ralith 

Maintainer information:
```yaml
attribute:
- rust-bindgen
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110126
