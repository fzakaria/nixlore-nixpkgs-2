From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Having custom cpython is not possible without copy-pasting big chunk of nix repo
Date: Mon, 02 Aug 2021 13:28:39 +0000
Message-ID: <132417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132417
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to try a very fresh cpython PR for MacOS.
The fix is not available by python version - it is not merged.

I tried to define custom derivation for cpython.
It is relatively easy (nonetheless a pile of hacks inside sits inside), but cpython has extra contract (implemented by passthruFun) required by lots of
python packages and they are not buildable without it.

passthruFun is local and it is not importable plus passthruFun refers to file in nixpkg repo - this is another pain point.

So now I have copy paste cpython derivation, passthruFun and replace ../../../file.nix with fetchurl with commit hash I need.

I conclude here nix derivation for cpython is unreasonably rigid 
and contradict with main Nix principle - everything is adjustable without hassle.

```
commit f90d817036015164f606b0dd9a9fbbcdd90c9b38 (HEAD -> nixpkgs-21.05-darwin, origin/nixpkgs-21.05-darwin)
Date:   Thu Jul 29 11:55:38 2021 +0200
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132417
