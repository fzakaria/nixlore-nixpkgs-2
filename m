From: "SamirHafez" <SamirHafez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaml-language-server: Fails to start due to missing `prettier` dependency
Date: Wed, 09 Dec 2020 13:59:46 +0000
Message-ID: <106449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106449
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest `yaml-language-server` fails to start:
```
internal/modules/cjs/loader.js:883
  throw err;
  ^

Error: Cannot find module 'prettier'
Require stack:
- /nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/out/server/src/languageservice/services/yamlFormatter.js
- /nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/out/server/src/languageservice/yamlLanguageService.js
- /nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/out/server/src/server.js
- /nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/bin/yaml-language-server
    at Function.Module._resolveFilename (internal/modules/cjs/loader.js:880:15)
    at Function.Module._load (internal/modules/cjs/loader.js:725:27)
    at Module.require (internal/modules/cjs/loader.js:952:19)
    at require (internal/modules/cjs/helpers.js:88:18)
    at Object.<anonymous> (/nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/out/server/src/languageservice/services/yamlFormatter.js:9:18)
    at Module._compile (internal/modules/cjs/loader.js:1063:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1092:10)
    at Module.load (internal/modules/cjs/loader.js:928:32)
    at Function.Module._load (internal/modules/cjs/loader.js:769:14)
    at Module.require (internal/modules/cjs/loader.js:952:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/out/server/src/languageservice/services/yamlFormatter.js',
    '/nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/out/server/src/languageservice/yamlLanguageService.js',
    '/nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/out/server/src/server.js',
    '/nix/store/0rgyg64rwgi2vpk27bi84094h27sd2w9-node_yaml-language-server-0.13.0/lib/node_modules/yaml-language-server/bin/yaml-language-server'
  ]
}
```
Problem goes away if `prettier-2.2.1` is added as a dependency to the node package for `yaml-language-server`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106449
base-commit: 101d42849dfa2edaf8d2180c1cf49fb727856e9c
