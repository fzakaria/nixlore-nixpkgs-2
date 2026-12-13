From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonup-ng: migrate python wrapper to by-name
Date: Sun, 13 Dec 2026 20:39:57 +0000
Message-ID: <602016.patch.c4e2a1db0932@nixpkgs.nixlore.dev>
In-Reply-To: <602016@nixpkgs.nixlore.dev>
References: <602016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602016/commits/c4e2a1db09325b3b8e6f50eff52efd5cde70dbf1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonup-ng/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix         | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pr/protonup-ng/package.nix

diff --git a/pkgs/by-name/pr/protonup-ng/package.nix b/pkgs/by-name/pr/protonup-ng/package.nix
new file mode 100644
index 000000000000..29125bdc6495
--- /dev/null
+++ b/pkgs/by-name/pr/protonup-ng/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.protonup-ng
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 454825fca2da..f384efd3a5c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8947,8 +8947,6 @@ with pkgs;
   steam-run = steam.run;
   steam-run-free = steam.run-free;
 
-  protonup-ng = with python3Packages; toPythonApplication protonup-ng;
-
   teeworlds-server = teeworlds.override { buildClient = false; };
 
   ut2004Packages = recurseIntoAttrs (callPackage ../by-name/ut/ut2004/packages.nix { });
