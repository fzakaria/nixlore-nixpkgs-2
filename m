From: "matusf" <matusf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: commitlint: missing dependency
Date: Tue, 22 Aug 2023 13:21:22 +0000
Message-ID: <250767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250767
X-GitHub-Login: matusf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `commitlint` results in an error:

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix-shell -p commitlint 
$ commitlint --from=HEAD~1
Error: Cannot find module "@commitlint/config-conventional" from "/home/matus/code/github/matusf/openapi-fuzzer"
    at resolveId (/nix/store/acv9vxzczrxdyqnp1gzyhsv7qxja46sh-_at_commitlint_slash_cli-17.6.7/lib/node_modules/@commitlint/cli/node_modules/@commitlint/resolve-extends/src/index.ts:131:14)
    at resolveConfig (/nix/store/acv9vxzczrxdyqnp1gzyhsv7qxja46sh-_at_commitlint_slash_cli-17.6.7/lib/node_modules/@commitlint/cli/node_modules/@commitlint/resolve-extends/src/index.ts:105:20)
    at /nix/store/acv9vxzczrxdyqnp1gzyhsv7qxja46sh-_at_commitlint_slash_cli-17.6.7/lib/node_modules/@commitlint/cli/node_modules/@commitlint/resolve-extends/src/index.ts:51:20
    at Array.reduce (<anonymous>)
    at loadExtends (/nix/store/acv9vxzczrxdyqnp1gzyhsv7qxja46sh-_at_commitlint_slash_cli-17.6.7/lib/node_modules/@commitlint/cli/node_modules/@commitlint/resolve-extends/src/index.ts:49:13)
    at resolveExtends (/nix/store/acv9vxzczrxdyqnp1gzyhsv7qxja46sh-_at_commitlint_slash_cli-17.6.7/lib/node_modules/@commitlint/cli/node_modules/@commitlint/resolve-extends/src/index.ts:25:19)
    at load (/nix/store/acv9vxzczrxdyqnp1gzyhsv7qxja46sh-_at_commitlint_slash_cli-17.6.7/lib/node_modules/@commitlint/cli/node_modules/@commitlint/load/src/load.ts:56:33)
    at async main (/nix/store/acv9vxzczrxdyqnp1gzyhsv7qxja46sh-_at_commitlint_slash_cli-17.6.7/lib/node_modules/@commitlint/cli/src/cli.ts:214:17) {
  code: 'MODULE_NOT_FOUND'
}
```
### Expected behavior
Successful lint

### Notify maintainers
There aren't any specified maintainers. The commit seems to be done by github-actions[bot]

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/sr8iirgqnzi8z88lzdy22cm0c28vxjif-nix-info
copying path '/nix/store/sr8iirgqnzi8z88lzdy22cm0c28vxjif-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11-200.fc38.x86_64, Fedora Linux, 38 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/home/matus/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250767
