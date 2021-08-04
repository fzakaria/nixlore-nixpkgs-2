From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: binaries produced by writeHaskell are killed on startup
Date: Wed, 04 Aug 2021 14:35:23 +0000
Message-ID: <132660.c892712084@nixpkgs.nixlore.dev>
In-Reply-To: <132660@nixpkgs.nixlore.dev>
References: <132660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132660#issuecomment-892712084
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm.

```ShellSession
$ nix-build -A tests.writers.simple.haskell
this path will be fetched (0.20 MiB download, 0.78 MiB unpacked):
  /nix/store/zvgiqlw17y13nb36jfrm9g1gyy9kkdyk-test-writers-haskell
copying path '/nix/store/zvgiqlw17y13nb36jfrm9g1gyy9kkdyk-test-writers-haskell' from 'https://cache.nixos.org'...
/nix/store/zvgiqlw17y13nb36jfrm9g1gyy9kkdyk-test-writers-haskell

$ ./result
[1]    35663 killed     ./result
```

```yaml
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
```
