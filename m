From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goproxy: init at 2020-08-02
Date: Mon, 03 Aug 2020 02:58:54 +0000
Message-ID: <94585.patch.c67eae8eeb52@nixpkgs.nixlore.dev>
In-Reply-To: <94585@nixpkgs.nixlore.dev>
References: <94585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94585/commits/c67eae8eeb52944892bdf37be16ebf28244144bf
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/goproxy/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/tools/goproxy/default.nix

diff --git a/pkgs/development/tools/goproxy/default.nix b/pkgs/development/tools/goproxy/default.nix
new file mode 100644
index 000000000000..efc40bd8a762
--- /dev/null
+++ b/pkgs/development/tools/goproxy/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildGoModule, fetchgit }:
+
+buildGoModule {
+  pname = "goproxy";
+  version = "unstable-2020-08-02";
+
+  src = fetchgit {
+    url = "https://git.sr.ht/~c00w/tooling";
+    rev = "b7d8a852aeed9789dcc6a8920dc23c159fa6e02f";
+    sha256 = "1jdcpyw889a90y51mnh7cl4izlidgypa926q3wh4x19hkm9vyy42";
+  } + "/goproxy";
+
+  vendorSha256 = null;
+
+  meta = with stdenv.lib; {
+    homepage = "https://git.sr.ht/~c00w/tooling";
+    description = "Serves a go folder as a goproxy";
+    maintainers = with maintainers; [ c00w ];
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6d406907ac6..898ff6d91e2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1035,6 +1035,8 @@ in
 
   gopacked = callPackage ../applications/misc/gopacked { };
 
+  goproxy = callPackage ../development/tools/goproxy { };
+
   gucci = callPackage ../tools/text/gucci { };
 
   grc = callPackage ../tools/misc/grc { };
