From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] callCabal2nix: Use stdenvNoCC
Date: Sun, 27 Feb 2022 08:18:58 +0000
Message-ID: <161961.c1053347264@nixpkgs.nixlore.dev>
In-Reply-To: <161961@nixpkgs.nixlore.dev>
References: <161961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161961#issuecomment-1053347264
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This LGTM.

I tested this with the following short nix file in the base of my nixpkgs checkout:

```nix
with import ./. {}; haskellPackages.hackage2nix "resourcet" "1.2.4.3"
```

Running from current `master` (3473f50affc):

```console
$ nix-build ./test.nix 
/nix/store/p99xbbc3jwb7v1bjmprzb66idry7m27r-cabal2nix-resourcet-1.2.4.3
```

Running from this PR (b4524d8eda7fae5fc81e83286a402a37526220eb):

```console
$ nix-build ./test.nix 
/nix/store/bwscp8sz4aqip2w60mv091bpvkbq9025-cabal2nix-resourcet-1.2.4.3
```

Comparing the output `.nix` files, you can see that they are the same:

```console
$ diff -u /nix/store/p99xbbc3jwb7v1bjmprzb66idry7m27r-cabal2nix-resourcet-1.2.4.3/default.nix /nix/store/bwscp8sz4aqip2w60mv091bpvkbq9025-cabal2nix-resourcet-1.2.4.3/default.nix 
$ echo $?
0
```
