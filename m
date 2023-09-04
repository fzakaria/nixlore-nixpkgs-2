From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlnavigator: init at 0.6.0
Date: Mon, 04 Sep 2023 16:39:09 +0000
Message-ID: <253163.c1705524524@nixpkgs.nixlore.dev>
In-Reply-To: <253163@nixpkgs.nixlore.dev>
References: <253163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253163#issuecomment-1705524524
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this is not working for me. I can get it built successfully and helix can indeed find the lsp on `hx --health`, but editing a Perl file does not show anything, and when running the generated binary, I get this:
```
[nix-shell:~/.cache/nixpkgs-review/pr-253163]$ ./results/perlnavigator/bin/perlnavigator
node:internal/modules/cjs/loader:1080
  throw err;
  ^

Error: Cannot find module 'vscode-languageserver/node'
Require stack:
- /nix/store/1vrb4s23r4yg34sgfqhk7smhjn10y0mh-perlnavigator-0.6.0/lib/node_modules/perlnavigator/server/out/server.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1077:15)
    at Module._load (node:internal/modules/cjs/loader:922:27)
    at Module.require (node:internal/modules/cjs/loader:1143:19)
    at require (node:internal/modules/cjs/helpers:121:18)
    at Object.<anonymous> (/nix/store/1vrb4s23r4yg34sgfqhk7smhjn10y0mh-perlnavigator-0.6.0/lib/node_modules/perlnavigator/server/out/server.js:4:16)
    at Module._compile (node:internal/modules/cjs/loader:1256:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1310:10)
    at Module.load (node:internal/modules/cjs/loader:1119:32)
    at Module._load (node:internal/modules/cjs/loader:960:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:81:12) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/1vrb4s23r4yg34sgfqhk7smhjn10y0mh-perlnavigator-0.6.0/lib/node_modules/perlnavigator/server/out/server.js'
  ]
}

Node.js v18.17.1
```
