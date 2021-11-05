From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auditwheel: set meta.platforms
Date: Fri, 05 Nov 2021 00:59:55 +0000
Message-ID: <144681.patch.a4ec5fa360d8@nixpkgs.nixlore.dev>
In-Reply-To: <144681@nixpkgs.nixlore.dev>
References: <144681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144681/commits/a4ec5fa360d85c8392299f6a6b37762c9a9cff88
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream supports linux only, as this package audits
manylinux wheels: https://github.com/pypa/auditwheel#installation
---
 pkgs/tools/package-management/auditwheel/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/auditwheel/default.nix b/pkgs/tools/package-management/auditwheel/default.nix
index 7c633698e389..ccb85080824c 100644
--- a/pkgs/tools/package-management/auditwheel/default.nix
+++ b/pkgs/tools/package-management/auditwheel/default.nix
@@ -52,5 +52,6 @@ python3.pkgs.buildPythonApplication rec {
       bsd3  # from https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-projects/pax-utils/lddtree.py
     ];
     maintainers = with maintainers; [ davhau ];
+    platforms = platforms.linux;
   };
 }
