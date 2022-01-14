From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Add official tailwindcss plugins
Date: Fri, 14 Jan 2022 08:06:59 +0000
Message-ID: <153677.c1012897597@nixpkgs.nixlore.dev>
In-Reply-To: <153677@nixpkgs.nixlore.dev>
References: <153677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153677#issuecomment-1012897597
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I am using it wrong, but it doesn't seem to be working for me.

`default.nix`:
```nix
with import <nixpkgs> { };

let
  tailwindWithPlugins = (import
    (builtins.fetchTarball {
      url =
        "https://github.com/NixOS/nixpkgs/archive/f73c4b132ef883af92a34208050e527d4e95c6ba.tar.gz";
      sha256 = "11dywadg62rj3w9ap87yxrxrdn23994900sdmnwlpcnwc6p5x9gl";
    })
    { }).nodePackages;
in
pkgs.mkShell rec {
  buildInputs = [
    tailwindWithPlugins.postcss
    tailwindWithPlugins.tailwindcss
    tailwindWithPlugins."@tailwindcss/typography"
  ];
}
```
`tailwind --help`:
```
internal/modules/cjs/loader.js:905
  throw err;
  ^

Error: Cannot find module 'postcss'
Require stack:
- /nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/lib/generateRules.js
- /nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/lib/expandTailwindAtRules.js
- /nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/processTailwindFeatures.js
- /nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/cli.js
    at Function.Module._resolveFilename (internal/modules/cjs/loader.js:902:15)
    at Function.Module._load (internal/modules/cjs/loader.js:746:27)
    at Module.require (internal/modules/cjs/loader.js:974:19)
    at require (internal/modules/cjs/helpers.js:93:18)
    at Object.<anonymous> (/nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/lib/generateRules.js:6:39)
    at Module._compile (internal/modules/cjs/loader.js:1085:14)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1114:10)
    at Module.load (internal/modules/cjs/loader.js:950:32)
    at Function.Module._load (internal/modules/cjs/loader.js:790:12)
    at Module.require (internal/modules/cjs/loader.js:974:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/lib/generateRules.js',
    '/nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/lib/expandTailwindAtRules.js',
    '/nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/processTailwindFeatures.js',
    '/nix/store/ggmj53c299b20n4sblgxq7bh2hjfdpqm-tailwindcss-3.0.11/lib/node_modules/tailwindcss/lib/cli.js'
  ]
}
```
Using the same `default.nix` but with rev 46821ea01c8f54d2a20f5a503809abfc605269d7 (current NixOS unstable):

`tailwind --help`:
```
tailwindcss v3.0.8
...
```
This is on NixOS. Maybe the `tailwindcss` update broke something?
