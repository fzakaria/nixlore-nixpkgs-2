From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Sat, 20 Nov 2021 01:05:17 +0000
Message-ID: <146601.c974564186@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#issuecomment-974564186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is interested: an overlay which makes shellcheck believe nix-shell is bash.

```diff
diff --git a/.config/nixpkgs/overlays/shellcheck-nix-shell.patch b/.config/nixpkgs/overlays/shellcheck-nix-shell.patch
new file mode 100644
index 0000000..8745112
--- /dev/null
+++ b/.config/nixpkgs/overlays/shellcheck-nix-shell.patch
@@ -0,0 +1,26 @@
+diff --git a/src/ShellCheck/Data.hs b/src/ShellCheck/Data.hs
+index e22b424..a1417a4 100644
+--- a/src/ShellCheck/Data.hs
++++ b/src/ShellCheck/Data.hs
+@@ -135,6 +135,7 @@ shellForExecutable name =
+         "ksh"   -> return Ksh
+         "ksh88" -> return Ksh
+         "ksh93" -> return Ksh
++        "nix-shell" -> return Bash -- dirty hack
+         _ -> Nothing
+ 
+ flagsForRead = "sreu:n:N:i:p:a:t:"
+diff --git a/src/ShellCheck/Parser.hs b/src/ShellCheck/Parser.hs
+index 92eb61f..dd7cadb 100644
+--- a/src/ShellCheck/Parser.hs
++++ b/src/ShellCheck/Parser.hs
+@@ -3302,7 +3302,8 @@ readScriptFile sourced = do
+         "dash",
+         "bash",
+         "bats",
+-        "ksh"
++        "ksh",
++        "nix-shell"
+         ]
+     badShells = [
+         "awk",
diff --git a/.config/nixpkgs/overlays/shellcheck.nix b/.config/nixpkgs/overlays/shellcheck.nix
new file mode 100644
index 0000000..09113d1
--- /dev/null
+++ b/.config/nixpkgs/overlays/shellcheck.nix
@@ -0,0 +1,12 @@
+final: prev: {
+  haskellPackages = prev.haskellPackages.override (oldArgs: {
+    overrides = final.lib.composeExtensions (oldArgs.overrides or (_: _: { }))
+      (hfinal: hprev: {
+        ShellCheck = final.haskell.lib.doJailbreak (hprev.ShellCheck.overrideAttrs (oldAttrs: with final; {
+          patches = oldAttrs.patches or [ ] ++ [
+            ./shellcheck-nix-shell.patch
+          ];
+        }));
+      });
+  });
+}
```
