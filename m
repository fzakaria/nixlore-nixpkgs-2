From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogs: mark as insecure
Date: Mon, 01 Feb 2021 11:42:31 +0000
Message-ID: <111552.patch.3e1092ff824b@nixpkgs.nixlore.dev>
In-Reply-To: <111552@nixpkgs.nixlore.dev>
References: <111552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111552/commits/3e1092ff824b161f3090dd12f8eb30ba8e2df9e4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gogs/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
index 48667ad8be39..8d92aac8cfcb 100644
--- a/pkgs/applications/version-management/gogs/default.nix
+++ b/pkgs/applications/version-management/gogs/default.nix
@@ -51,5 +51,11 @@ buildGoPackage rec {
     homepage = "https://gogs.io";
     license = licenses.mit;
     maintainers = [ maintainers.schneefux ];
+    knownVulnerabilities = [
+      "CVE-2018-15178"
+      "CVE-2020-9329"
+      "CVE-2020-14958"
+      "CVE-2020-15867"
+    ];
   };
 }
