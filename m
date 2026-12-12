From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jami: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:39:30 +0000
Message-ID: <601564.patch.7fb548bb06c0@nixpkgs.nixlore.dev>
In-Reply-To: <601564@nixpkgs.nixlore.dev>
References: <601564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601564/commits/7fb548bb06c0a9035e45a4f90e73d168b340c242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jami/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ja/jami/package.nix b/pkgs/by-name/ja/jami/package.nix
index e12b5809061e..baebe25a9e98 100644
--- a/pkgs/by-name/ja/jami/package.nix
+++ b/pkgs/by-name/ja/jami/package.nix
@@ -210,6 +210,9 @@ stdenv.mkDerivation rec {
 
   dontWrapGApps = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     wrapGAppsHook3
     qt6Packages.wrapQtAppsHook
