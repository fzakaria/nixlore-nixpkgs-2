From: "Leon Vack" <dev@lvack.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-desktopitem: name was being used instead of desktopName
Date: Thu, 15 Oct 2020 12:39:56 +0000
Message-ID: <100591.patch.f275b320d972@nixpkgs.nixlore.dev>
In-Reply-To: <100591@nixpkgs.nixlore.dev>
References: <100591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100591/commits/f275b320d9721cc49f0aec1c7918483c2ae6f568
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Name should be used as filename and desktopName for the name attribute of the desktop entry (according to docs).
---
 pkgs/build-support/make-desktopitem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
index fd46e2985131..8e51dc1b8480 100644
--- a/pkgs/build-support/make-desktopitem/default.nix
+++ b/pkgs/build-support/make-desktopitem/default.nix
@@ -30,7 +30,7 @@ let
     "Icon" = nullableToString icon;
     "Comment" = nullableToString comment;
     "Terminal" = nullableToString terminal;
-    "Name" = toString name;
+    "Name" = toString desktopName;
     "GenericName" = nullableToString genericName;
     "MimeType" = nullableToString mimeType;
     "Categories" = nullableToString categories;
