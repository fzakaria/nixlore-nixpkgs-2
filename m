From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-03-23
Date: Mon, 04 Apr 2022 14:49:20 +0000
Message-ID: <165406.c1087653740@nixpkgs.nixlore.dev>
In-Reply-To: <165406@nixpkgs.nixlore.dev>
References: <165406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165406#issuecomment-1087653740
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vcunat, seems like a temp networking issue:
> 
> ```
> machine # error: unable to download 'https://salsa.debian.org/debian/keyutils/raw/4cecffcb8e2a2aa4ef41777ed40e4e4bcfb2e5bf/debian/patches/Make-build-reproducible.patch': Couldn't resolve host name (6)
> machine # error: builder for '/nix/store/f450ks5xaq790h43nc5r78x69cr4721q-Make-build-reproducible.patch.drv' failed with exit code 1
> ```

It looks to me like the failed DNS resolution is intended, because it is sandboxed. The failure however isn't.

I suspect it could be as simple as adding keyutils to deps, though I can't say why this started failing.

https://github.com/NixOS/nixpkgs/blob/156b3dd93a9b2e785b889a3c7be4df524688fea3/nixos/tests/installer.nix#L306-L308

```patch
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 2cfadf85c93..5fdbfb9623f 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -312,6 +312,7 @@ let
             desktop-file-utils
             docbook5
             docbook_xsl_ns
+            keyutils
             libxml2.bin
             libxslt.bin
             nixos-artwork.wallpapers.simple-dark-gray-bottom
```

Nope, fails the same.
