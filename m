From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TerosHDL
Date: Fri, 28 Oct 2022 21:06:43 +0000
Message-ID: <198349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198349
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The goal of TerosHDL is to provide an open source IDE for HDL developers with functionalities commonly used by software developers. The IDE consist of a bunch of tools and on top of them is the VS Code plugin. Some tools are developed by Teros Technology organization and others come from open source projects. All the tools are organized in different backends and exposed to the GUI with the plugin.

**Metadata**

* homepage URL: https://terostechnology.github.io/
* source URL: https://github.com/TerosTechnology/vscode-terosHDL.git
* license: gpl3
* platforms: ?

I'm actually not interested in this. The reason I'm making this issue, is that I tried making it myself anyway because I was bored. So, if anyone **is** actually interested in this, they can get a head start from my branch.
https://github.com/SuperSamus/nixpkgs/tree/vscode-teroshdl

Things missing:
- `vunit-hdl` doesn't pass tests
- The extension needs work in general
- Every new app should be a separate commit
- Some of these should be `buildPythonApplication`, not `buildPythonPackage`, and in a different path
- The VS Code extension needs to be modified to not use a hardcoded read-only path (I put a comment pointing to it in the source code)
- Technically `wasmtime-py` should be at version 2.0.0, but the other packages right now ask for a smaller version

The extension technically builds and appears in VS Code, though it doesn't work.
To test (assuming that `pwd` is your local nixpkgs with the changes):
```bash
nix-shell -p "(vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [ teros-technology.teroshdl ]; })" -I nixpkgs=.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198349
