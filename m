From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.notmuch: Fix build
Date: Tue, 03 Aug 2021 21:02:37 +0000
Message-ID: <132592.patch.23b7966ea856@nixpkgs.nixlore.dev>
In-Reply-To: <132592@nixpkgs.nixlore.dev>
References: <132592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132592/commits/23b7966ea8568d70650c2f61ece3fbbf9447451a
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 8bb16acd59e3..7b2b29033fdf 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
   dontGzipMan = true; # already compressed
 
   passthru = {
-    pythonSourceRoot = "${src.name}/bindings/python";
+    pythonSourceRoot = "notmuch-${version}/bindings/python";
     inherit version;
   };
 
