From: "Hugo Tavares Reis" <hugo@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gospider: init at 1.1.2
Date: Sat, 29 Aug 2020 19:50:37 +0000
Message-ID: <96634.patch.0040069802ba@nixpkgs.nixlore.dev>
In-Reply-To: <96634@nixpkgs.nixlore.dev>
References: <96634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96634/commits/0040069802ba7a972ca5923c043fb13bfb615a60
X-GitHub-Login: htr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gospider/default.nix | 27 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/security/gospider/default.nix

diff --git a/pkgs/tools/security/gospider/default.nix b/pkgs/tools/security/gospider/default.nix
new file mode 100644
index 000000000000..12538f5f6c8f
--- /dev/null
+++ b/pkgs/tools/security/gospider/default.nix
@@ -0,0 +1,27 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+
+buildGoModule rec {
+  pname = "gospider";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "jaeles-project";
+    repo = "gospider";
+    rev = "v${version}";
+    sha256 = "112bf0i5rkfssqbc55y46w237c0yilxamm5swys9ywir5k38nn1l";
+  };
+
+  vendorSha256 = "0j6pngcdjral95zjxicq2d94xigwjk1vl1birq84j25kjr27yb2n";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Fast web spider written in Go";
+    homepage = "https://github.com/jaeles-project/gospider";
+    license = licenses.mit;
+    maintainers = with maintainers; [ htr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27183fd173a8..a0603b057c5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26579,6 +26579,8 @@ in
 
   gobuster = callPackage ../tools/security/gobuster { };
 
+  gospider = callPackage ../tools/security/gospider { };
+
   guetzli = callPackage ../applications/graphics/guetzli { };
 
   gummi = callPackage ../applications/misc/gummi { };
