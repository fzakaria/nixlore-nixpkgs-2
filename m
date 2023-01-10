From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tsserver starts with `Cannot find package 'typescript'`
Date: Tue, 10 Jan 2023 14:50:53 +0000
Message-ID: <210051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210051
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've configured typescript-language-server in neovim for a long time but this was the first time in a long time that I tried to actually use it and it doesn't seem to
```
[START][2023-01-10 15:24:31] LSP logging initiated
[ERROR][2023-01-10 15:24:31] .../vim/lsp/rpc.lua:734	"rpc"	"typescript-language-server"	"stderr"	"node:internal/errors:484\n    ErrorCaptureStackTrace(err);\n    ^\n\nError [ERR_MODULE_NOT_FOUND]: Cannot find package 'typescript' imported from /nix/store/8v7w4af4rsvl8spdb0smg83525xzx618-typescript-language-server-2.2.0/lib/node_modules/typescript-language-server/lib/ts-protocol.js\n    at new NodeError (node:internal/errors:393:5)\n    at packageResolve (node:internal/modules/esm/resolve:860:9)\n    at moduleResolve (node:internal/modules/esm/resolve:909:20)\n    at defaultResolve (node:internal/modules/esm/resolve:1124:11)\n    at nextResolve (node:internal/modules/esm/loader:163:28)\n    at ESMLoader.resolve (node:internal/modules/esm/loader:841:30)\n    at ESMLoader.getModuleJob (node:internal/modules/esm/loader:424:18)\n    at ModuleWrap.<anonymous> (node:internal/modules/esm/module_job:76:40)\n    at link (node:internal/modules/esm/module_job:75:36) {\n  code: 'ERR_MODULE_NOT_FOUND'\n}\n\nNode.js v18.12.1\n"
[START][2023-01-10 15:24:47] LSP logging initiated

```
The dependency seems to be set though:
```
  typescript-language-server = prev.typescript-language-server.override {
    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
    postInstall = ''
      wrapProgram "$out/bin/typescript-language-server" \
        --suffix PATH : ${lib.makeBinPath [ final.typescript ]}
    '';
  };
```
### Steps To Reproduce
Try to start typescript-language-server
 dont know enough about javascript to feel like I can handle this,

### Metadata
This is on a recent nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210051
