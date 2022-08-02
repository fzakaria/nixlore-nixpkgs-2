From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: node-packages cannot be generated
Date: Tue, 02 Aug 2022 22:25:03 +0000
Message-ID: <184913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184913
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`node-packages` cannot be generated, due to `webassemblyjs`'s maintainer publishing new packages that depend on other packages of theirs that don't exist (https://github.com/xtuc/webassemblyjs/issues/1132).

### Steps to reproduce

Attempt to generate `node-packages`

```
http request GET https://registry.npmjs.org/webassemblyjs
http 200 https://registry.npmjs.org/webassemblyjs
info attempt registry request try #1 at 5:48:17 p.m.
http request GET https://registry.npmjs.org/@webassemblyjs%2Fhelper-numbers
http 200 https://registry.npmjs.org/@webassemblyjs%2Fhelper-numbers
Cannot resolve version: @webassemblyjs/helper-numbers@1.11.3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184913
