From: "rople380" <55679162+rople380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bit: init at 0.5.11
Date: Mon, 12 Oct 2020 15:20:22 +0000
Message-ID: <100340.patch.2fc169ab72fc@nixpkgs.nixlore.dev>
In-Reply-To: <100340@nixpkgs.nixlore.dev>
References: <100340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100340/commits/2fc169ab72fca47c94865da1b7290122f7ba1b3e
X-GitHub-Login: rople380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/bit/default.nix        | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/version-management/bit/default.nix

diff --git a/pkgs/applications/version-management/bit/default.nix b/pkgs/applications/version-management/bit/default.nix
new file mode 100644
index 000000000000..47611e631a30
--- /dev/null
+++ b/pkgs/applications/version-management/bit/default.nix
@@ -0,0 +1,24 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "bit";
+  version = "0.5.11";
+
+  src = fetchFromGitHub {
+    owner = "chriswalz";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1rdi6wsr5w64gvqkdysxrxfjxi3xbwigy3sk8wsx9zp4fql9xnw1";
+  };
+
+  subPackages = [ "." ];
+
+  vendorSha256 = "16c1mcvz3z17pixp904hazivx2n7y592nlx3ndnyajk7ljmnwfzy";
+
+  meta = with lib; {
+    description = "Bit is a modern Git CLI";
+    homepage = "https://github.com/chriswalz/bit";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rople380 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78dd13023808..20b290bf1758 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19872,6 +19872,8 @@ in
     glew = glew110;
   };
 
+  bit = callPackage ../applications/version-management/bit { };
+
   bitkeeper = callPackage ../applications/version-management/bitkeeper {
     gperf = gperf_3_0;
   };
