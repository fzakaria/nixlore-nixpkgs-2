From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Fri, 19 Nov 2021 19:01:36 +0000
Message-ID: <146382.c974329776@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-974329776
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW: Enabling debug symbols need to set configure flags --enable-debug-symbols and set dontStrip = true. separateDebugInfo won't work due to #146275.

Can you share exact change needed? Here is my non-working example of enabling the symbols:

```diff
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -124 +124 @@ let
-                 else [ "--enable-release" ];
+                 else [ "--enable-release" "--enable-debug-symbols" ];
@@ -130,0 +131,2 @@ buildStdenv.mkDerivation ({
+  dontStrip = true;
+
```

```
$ nix build -f. firefox
$ gdb ./result/bin/.firefox-wrapped
Reading symbols from ./result/bin/.firefox-wrapped...
(No debugging symbols found in ./result/bin/.firefox-wrapped)
```
