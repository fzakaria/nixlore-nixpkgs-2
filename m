From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgsStatic.openldap: mark as broken
Date: Wed, 31 May 2023 21:29:53 +0000
Message-ID: <235270.patch.852d8ec9eea9@nixpkgs.nixlore.dev>
In-Reply-To: <235270@nixpkgs.nixlore.dev>
References: <235270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235270/commits/852d8ec9eea9e50a97e5d3bb652b222d0dcf7828
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openldap/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index e1801b80c38b..b38d367d50a9 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -131,5 +131,9 @@ stdenv.mkDerivation rec {
     license = licenses.openldap;
     maintainers = with maintainers; [ ajs124 das_j hexa ];
     platforms = platforms.unix;
+
+    # https://bugs.openldap.org/show_bug.cgi?id=10056
+    broken = stdenv.hostPlatform.isStatic;
+    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
   };
 }
