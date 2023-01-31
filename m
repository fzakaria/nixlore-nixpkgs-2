From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.zhwu95.riscv: init at 0.0.8
Date: Tue, 31 Jan 2023 21:01:03 +0000
Message-ID: <213607.c1411064621@nixpkgs.nixlore.dev>
In-Reply-To: <213607@nixpkgs.nixlore.dev>
References: <213607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213607#issuecomment-1411064621
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installed the package by copy-pasting it into my system directly (don't know how to test vscode package with nixpkgs-review):

```diff
❯ git diff home-manager/home.nix
diff --git a/home-manager/home.nix b/home-manager/home.nix
index c62ce61..ca2047a 100644
--- a/home-manager/home.nix
+++ b/home-manager/home.nix
@@ -26,6 +26,21 @@
     extensions = with pkgs.vscode-extensions; [
       haskell.haskell
       justusadam.language-haskell
+      (pkgs.vscode-utils.buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "riscv";
+          publisher = "zhwu95";
+          version = "0.0.8";
+          sha256 = "sha256-PXaHSEXoN0ZboHIoDg37tZ+Gv6xFXP4wGBS3YS/53TY=";
+        };
+        meta = with lib; {
+          description = "Basic RISC-V colorization and snippets support.";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=zhwu95.riscv";
+          homepage = "https://github.com/zhuanhao-wu/vscode-riscv-support";
+          license = licenses.mit;
+          maintainers = with maintainers; [ msm ];
+        };
+      })
     ];
   };
```

Looks like it works:

![image](https://user-images.githubusercontent.com/7026881/215881901-05af2357-e6bc-4494-98d9-1a862c9608d4.png)
