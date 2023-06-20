From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: fix crosscompilation for 16.x
Date: Tue, 20 Jun 2023 15:11:11 +0000
Message-ID: <238597.c1598985494@nixpkgs.nixlore.dev>
In-Reply-To: <238597@nixpkgs.nixlore.dev>
References: <238597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238597#issuecomment-1598985494
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik I meant [this bit](https://github.com/NixOS/nixpkgs/pull/226551/files#diff-aaa35d68512c62164bdfc12f65685eae233d764c393a88b9f438bae1fb596b05L39) (to be changed [here](https://github.com/NixOS/nixpkgs/blob/dc5fde10cde912b998040f7dcb2ff847431504ce/pkgs/development/compilers/llvm/16/clang/default.nix#L39)):

```diff
-] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
```

It's not a big deal (cross comp will work without it; this just lets us skip an extra LLVM build in cases where the build platform can execute host platform binaries — i.e. x86_64 and i386), I mostly just wanted to keep the LLVM package sets in sync.
