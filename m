From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: read url bodies within the retry loop
Date: Mon, 09 Oct 2023 22:02:19 +0000
Message-ID: <260011.c1753946856@nixpkgs.nixlore.dev>
In-Reply-To: <260011@nixpkgs.nixlore.dev>
References: <260011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260011#issuecomment-1753946856
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me
```console
$ nix build github:nixos/nixpkgs#bitwarden --option substituters ''
error: builder for '/nix/store/a49pbxzg99z3j8yi8n27ibb1r0w73r90-bitwarden-2023.9.0-npm-deps.drv' failed with exit code 1;
       last 10 log lines:
       > node_modules/dir-compare/node_modules/minimatch
       > node_modules/through2-filter
       > node_modules/static-module/node_modules/magic-string
       > node_modules/@babel/plugin-transform-unicode-sets-regex
       > node_modules/@babel/plugin-syntax-export-namespace-from
       > node_modules/stat-mode
       > Error: unknown error
       >
       > Caused by:
       >     [55] Failed sending data to the peer
       For full logs, run 'nix log /nix/store/a49pbxzg99z3j8yi8n27ibb1r0w73r90-bitwarden-2023.9.0-npm-deps.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-openssh-9.5p1.drv-0': Directory not empty
error: 1 dependencies of derivation '/nix/store/531n38krd1jxbycp954sg5cm1fp2p6w4-bitwarden-2023.9.0.drv' failed to build
$
```
vs
```
$ nix build github:lilyinstarlight/nixpkgs/fix/prefetch-npm-deps-network-error-recovery#bitwarden --option substituters ''
$
```
