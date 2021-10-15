From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `netlify-cli` build
Date: Fri, 15 Oct 2021 00:09:02 +0000
Message-ID: <141682.c943854454@nixpkgs.nixlore.dev>
In-Reply-To: <141682@nixpkgs.nixlore.dev>
References: <141682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141682#issuecomment-943854454
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, but at runtime I get

a stack trace
```

   ╭───────────────────────────────────────╮
   │                                       │
   │   Update available 6.9.30 → 6.13.2    │
   │    Run npm i netlify-cli to update    │
   │                                       │
   ╰───────────────────────────────────────╯

/nix/store/qciy3rlg0x6jzaczmfsi9z7vakmx1yfi-netlify-cli-6.9.30/lib/node_modules/netlify-cli/node_modules/cli-ux/lib/styled/table.js:285
        columns: command_1.flags.string({ exclusive: ['extended'], description: 'only show provided columns (comma-separated)' }),
                                 ^

TypeError: Cannot read property 'string' of undefined
    at /nix/store/qciy3rlg0x6jzaczmfsi9z7vakmx1yfi-netlify-cli-6.9.30/lib/node_modules/netlify-cli/node_modules/cli-ux/lib/styled/table.js:285:34
    at Object.<anonymous> (/nix/store/qciy3rlg0x6jzaczmfsi9z7vakmx1yfi-netlify-cli-6.9.30/lib/node_modules/netlify-cli/node_modules/cli-ux/lib/styled/table.js:314:3)
    at Module._compile (internal/modules/cjs/loader.js:1085:14)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1114:10)
    at Module.load (internal/modules/cjs/loader.js:950:32)
    at Function.Module._load (internal/modules/cjs/loader.js:790:12)
    at Module.require (internal/modules/cjs/loader.js:974:19)
    at require (internal/modules/cjs/helpers.js:93:18)
    at Object.<anonymous> (/nix/store/qciy3rlg0x6jzaczmfsi9z7vakmx1yfi-netlify-cli-6.9.30/lib/node_modules/netlify-cli/node_modules/cli-ux/lib/index.js:14:36)
    at Module._compile (internal/modules/cjs/loader.js:1085:14)

```
and a suggestion to update from 6.9 to 6.13. I hope that will fix it.
