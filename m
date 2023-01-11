From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsserver starts with `Cannot find package 'typescript'`
Date: Wed, 11 Jan 2023 06:09:43 +0000
Message-ID: <210051.c1378283393@nixpkgs.nixlore.dev>
In-Reply-To: <210051@nixpkgs.nixlore.dev>
References: <210051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210051#issuecomment-1378283393
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it was broken in 13b82a8cde26ca331d63e3f3dde6e48442a83b8d (https://github.com/NixOS/nixpkgs/pull/207353), which updated typescript-language-server from 2.1.0 to 2.2.0.

Checking
```
❯ git checkout 13b82a8cde26ca331d63e3f3dde6e48442a83b8d~
HEAD is now at e8ee153b171 Merge pull request #207152 from figsoda/pods
❯ $(nix-build -A nodePackages.typescript-language-server)/bin/typescript-language-server
error: required option '--stdio' not specified
❯ git checkout 13b82a8cde26ca331d63e3f3dde6e48442a83b8d
Previous HEAD position was e8ee153b171 Merge pull request #207152 from figsoda/pods
HEAD is now at 13b82a8cde2 nodePackages.rush: init at 5.88.0
❯ $(nix-build -A nodePackages.typescript-language-server)/bin/typescript-language-server
node:internal/errors:484
    ErrorCaptureStackTrace(err);
    ^

Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'typescript' imported from /nix/store/nd8fqvbwbryimrmhz8nsc1bqrfyqw6x8-typescript-language-server-2.2.0/lib/node_modules/typescript-language-server/lib/ts-protocol.js
    at new NodeError (node:internal/errors:393:5)
    at packageResolve (node:internal/modules/esm/resolve:860:9)
    at moduleResolve (node:internal/modules/esm/resolve:909:20)
    at defaultResolve (node:internal/modules/esm/resolve:1124:11)
    at nextResolve (node:internal/modules/esm/loader:163:28)
    at ESMLoader.resolve (node:internal/modules/esm/loader:841:30)
    at ESMLoader.getModuleJob (node:internal/modules/esm/loader:424:18)
    at ModuleWrap.<anonymous> (node:internal/modules/esm/module_job:76:40)
    at link (node:internal/modules/esm/module_job:75:36) {
  code: 'ERR_MODULE_NOT_FOUND'
}

Node.js v18.12.1
```
