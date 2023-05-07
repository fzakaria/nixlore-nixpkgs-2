From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] killport: init at 0.8.0
Date: Sun, 07 May 2023 13:56:11 +0000
Message-ID: <229259.c1537448349@nixpkgs.nixlore.dev>
In-Reply-To: <229259@nixpkgs.nixlore.dev>
References: <229259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229259#issuecomment-1537448349
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summoning @wegank who knows `darwin` (and because I don't want to ping the whole `darwin-maintainers` team).

But you could *probably* just add `meta.broken = stdenv.isDarwin && stdenv.isAarch64` or even `platforms = platforms.linux;` and call it a day :^)

---

Some minor formating nit:
```patch
diff --git a/pkgs/tools/misc/killport/default.nix b/pkgs/tools/misc/killport/default.nix
index 1c2b3bf884e..ca862ad6323 100644
--- a/pkgs/tools/misc/killport/default.nix
+++ b/pkgs/tools/misc/killport/default.nix
@@ -3,6 +3,7 @@
 , fetchCrate
 , llvmPackages
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "killport";
   version = "0.7.0";
@@ -20,8 +21,6 @@ rustPlatform.buildRustPackage rec {
     description = "A command-line tool to easily kill processes running on a specified port";
     homepage = "https://github.com/jkfran/killport";
     license = licenses.mit;
-    maintainers = with maintainers; [
-      sno2wman
-    ];
+    maintainers = with maintainers; [ sno2wman ];
   };
```

---

**Edit:** Also make sure to squash your 4 commits into a single titled `killport: init at 0.7.0` to be on par with the format outlined in https://github.com/NixOS/nixpkgs/blob/9757bdca3bfc13fd21d9e9d28517793bfc5143a8/CONTRIBUTING.md#submitting-changes
