From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove usages of non-toplevel `fetchPypi`
Date: Sun, 21 May 2023 15:25:07 +0000
Message-ID: <233252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233252
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #211256, `fetchPypi` was moved to top level, and `python3.pkgs.fetchPypi` and `python3Packages.fetchPypi` are aliases of `fetchPypi` from the top level

To find the usages of these aliases, you can search for `\.fetchPypi` in the repository

```bash
rg '\.fetchPypi'
```

Note that there are false positives (e.g. when used in overlays) and this also might not include all usages (let inherit)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233252
