From: "Alexandre Macabies" <web+oss@zopieux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] improut: init at 1.0
Date: Sat, 29 Aug 2020 19:25:28 +0000
Message-ID: <96632.patch.74fceb7f9988@nixpkgs.nixlore.dev>
In-Reply-To: <96632@nixpkgs.nixlore.dev>
References: <96632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96632/commits/74fceb7f9988f9e0aa86c77b74359948ec0b6aa4
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/improut/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/improut/default.nix

diff --git a/pkgs/servers/improut/default.nix b/pkgs/servers/improut/default.nix
new file mode 100644
index 000000000000..64ed575972bb
--- /dev/null
+++ b/pkgs/servers/improut/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub, pkgs }:
+
+buildGoModule rec {
+  pname = "improut";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "zopieux";
+    repo = pname;
+    sha256 = "06wk397fa27fx20s6vvg0q85f2zq500bqqr565fl19j4wgxv8yhm";
+    rev = "v${version}";
+  };
+
+  vendorSha256 = "0xxcv6nx54g1wpzkrk92i2lpgkxvyddyv160q0gq14mvmn10af4j";
+
+  # Tests rely on a fs with xattr support, which we don't have during build.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Dead simple image hosting";
+    homepage = "https://github.com/zopieux/improut";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zopieux ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 411e97932855..f28fe2fe058e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16339,6 +16339,8 @@ in
 
   imgproxy = callPackage ../servers/imgproxy { };
 
+  improut = callPackage ../servers/improut { };
+
   ircdHybrid = callPackage ../servers/irc/ircd-hybrid { };
 
   jboss = callPackage ../servers/http/jboss { };
