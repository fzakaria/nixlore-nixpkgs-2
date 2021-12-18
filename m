From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tightvnc: mark as insecure (fixes #150704)
Date: Sat, 18 Dec 2021 12:55:36 +0000
Message-ID: <151182.patch.d95603039c64@nixpkgs.nixlore.dev>
In-Reply-To: <151182@nixpkgs.nixlore.dev>
References: <151182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151182/commits/d95603039c642c926d7e9dddea48d447506e044c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 034d277c6e32133163d2fd5d7ead0b4b70f478a2)
---
 pkgs/tools/admin/tightvnc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/admin/tightvnc/default.nix b/pkgs/tools/admin/tightvnc/default.nix
index 1bfb3be113da..872192fc97fd 100644
--- a/pkgs/tools/admin/tightvnc/default.nix
+++ b/pkgs/tools/admin/tightvnc/default.nix
@@ -81,5 +81,9 @@ stdenv.mkDerivation {
 
     maintainers = [];
     platforms = lib.platforms.unix;
+
+    knownVulnerabilities = [ "CVE-2021-42785" ];
+    # Unfortunately, upstream doesn't maintain the 1.3 branch anymore, and the
+    # new 2.x branch is substantially different (requiring either Windows or Java)
   };
 }
