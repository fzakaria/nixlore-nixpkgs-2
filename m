From: "Hallam Smith" <me@hcssmith.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stagit-gopher: init at 0.9.3
Date: Mon, 15 Jun 2020 14:57:32 +0000
Message-ID: <90502.patch.9a8e69f734b6@nixpkgs.nixlore.dev>
In-Reply-To: <90502@nixpkgs.nixlore.dev>
References: <90502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90502/commits/9a8e69f734b63e882f02205a13fa491b86c71b3a
X-GitHub-Login: hcssmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/stagit-gopher/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/stagit-gopher/default.nix

diff --git a/pkgs/development/tools/stagit-gopher/default.nix b/pkgs/development/tools/stagit-gopher/default.nix
new file mode 100644
index 000000000000..11f840a0e925
--- /dev/null
+++ b/pkgs/development/tools/stagit-gopher/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, libgit2, fetchgit }:
+
+stdenv.mkDerivation rec {
+  pname = "stagit-gopher";
+  version = "0.9.3";
+
+  src = fetchgit {
+    url = "git://git.codemadness.org/stagit-gopher";
+    rev = version;
+    sha256 = "0dcyi3k900jb8p5qhgfk91gvplblysgfz1vyn6pqrlk931hpac80";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  buildInputs = [ libgit2 ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://git.codemadness.org/stagit-gopher/file/README.html";
+    description = "Static git site generator for gopher";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ hcssmith ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b75778322fe..4282d2906ca0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2192,6 +2192,8 @@ in
 
   stagit = callPackage ../development/tools/stagit { };
 
+  stagit-gopher = callPackage ../development/tools/stagit-gopher { };
+
   statserial = callPackage ../tools/misc/statserial { };
 
   step-ca = callPackage ../tools/security/step-ca { };
@@ -15753,7 +15755,7 @@ in
 
   hiawatha = callPackage ../servers/http/hiawatha {};
 
-  home-assistant = callPackage ../servers/home-assistant { 
+  home-assistant = callPackage ../servers/home-assistant {
     python3 = python37;
   };
 
