From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsserver starts with `Cannot find package 'typescript'`
Date: Wed, 11 Jan 2023 05:29:31 +0000
Message-ID: <210051.c1378259539@nixpkgs.nixlore.dev>
In-Reply-To: <210051@nixpkgs.nixlore.dev>
References: <210051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210051#issuecomment-1378259539
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message in those threads seems to be server starting correctly and reporting that it can't find a tsserver, with some variation on "Could not find a valid TypeScript installation" or "Could not find a valid tsserver version".

The error message in the top post, and that I'm also seeing, seems to be that the language server can't even start enough to report a proper error, with the message reported from node itself:

```
Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'typescript' imported from [...]
```

Adding the `--tsserver-path` option doesn't seem to make any difference for me.

```
❯ ./result/bin/typescript-language-server --tsserver-path /nix/store/dl9sbfyxndm2qwjhlknsicd2pj329fqz-typescript-4.9.4/lib/node_modules/typescript/lib
node:internal/errors:484
    ErrorCaptureStackTrace(err);
    ^

Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'typescript' imported from /nix/store/nd8fqvbwbryimrmhz8nsc1bqrfyqw6x8-typescript-language-server-2.2.0/lib/node_modules/typesc
```
