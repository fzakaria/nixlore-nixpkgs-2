From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sat, 18 Mar 2023 13:37:15 +0000
Message-ID: <194942.c1474853947@nixpkgs.nixlore.dev>
In-Reply-To: <194942@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#issuecomment-1474853947
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it is not working on NixOS as the binary (balena) is not patched.

I tried to add `autoPatchelfHook` and `stdenv.cc.cc.lib` to the `nativeBuildInputs` like this:

```
  nativeBuildInputs = [ unzip stdenv.cc.cc.lib autoPatchelfHook ];
```
which allows the derivation to build + patch the binaries but leads to this awesome error:

```
❯ balena
pkg/prelude/bootstrap.js:1
,"index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["extend-shallow"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js","node_modules"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["define-property"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["is-extendable"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["extend-shallow"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["extend-shallow"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["package.json","index.js"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["extend-shallow"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["has-value","has-values"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["define-property"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["is-number","kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["isobject"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["define-property","kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}["kind-of"]{"mode":16877,"size":0,"isFileValue":false,"isDirectoryValue":true,"isSocketValue":false,"isSymbolicLinkValue":false}(function(process, require, console, EXECPATH_FD, PAYLOAD_POSITION, PAYLOAD_SIZE) { return (function (REQUIRE_COMMON, VIRTUAL_FILESYSTEM, DEFAULT_ENTRYPOINT, SYMLINKS, DICT, DOCOMPRESS) { 
^

SyntaxError: Unexpected token ','
    at new Script (vm.js:103:7)
    at readPrelude (internal/bootstrap/pkg.js:29:13)
    at internal/bootstrap/pkg.js:36:18
    at internal/bootstrap/pkg.js:43:4
    at internal/bootstrap/pkg.js:44:2

```

I resorted to run the binary with [nix-ld](https://github.com/Mic92/nix-ld) in the meantime.
