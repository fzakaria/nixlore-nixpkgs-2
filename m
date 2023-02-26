From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish.nix
Date: Sun, 26 Feb 2023 15:45:53 +0000
Message-ID: <218451.c1445393091@nixpkgs.nixlore.dev>
In-Reply-To: <218451@nixpkgs.nixlore.dev>
References: <218451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218451#issuecomment-1445393091
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is because you have something that's not a package in `environment.systemPackages`, this patch should fix the issue
```patch
--- a/flake.nix
+++ b/flake.nix
@@ -47,7 +47,7 @@
         {
           # Flake packages
           environment.systemPackages = [
-            inputs.gbar
+            inputs.gbar.defaultPackage.x86_64-linux
           ];
         }
       ];
```
