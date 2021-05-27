From: "yannick" <yl@infolead.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add SoftMaker Office 2018
Date: Thu, 27 May 2021 15:04:56 +0000
Message-ID: <124592.patch.62ac5a4cf708@nixpkgs.nixlore.dev>
In-Reply-To: <124592@nixpkgs.nixlore.dev>
References: <124592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124592/commits/62ac5a4cf7087655cf8651ae313010777650b6dd
X-GitHub-Login: yannickloth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../softmaker/softmaker_office_2018.nix       | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/office/softmaker/softmaker_office_2018.nix

diff --git a/pkgs/applications/office/softmaker/softmaker_office_2018.nix b/pkgs/applications/office/softmaker/softmaker_office_2018.nix
new file mode 100644
index 000000000000..1248eb351a71
--- /dev/null
+++ b/pkgs/applications/office/softmaker/softmaker_office_2018.nix
@@ -0,0 +1,28 @@
+{ callPackage
+, fetchurl
+
+  # This is a bit unusual, but makes version and hash easily
+  # overridable. This is useful when people have an older version of
+  # Softmaker Office or when the upstream archive was replaced and
+  # nixpkgs is not in sync yet.
+, officeVersion ? {
+  version = "982";
+  edition = "2018";
+  hash = "sha256-A45q/irWxKTLszyd7Rv56WeqkwHtWg4zY9YVxqA/KmQ=";
+}
+
+, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  inherit (officeVersion) version edition;
+
+  pname = "softmaker-office-2018";
+  suiteName = "SoftMaker Office 2018";
+
+  src = fetchurl {
+    inherit (officeVersion) hash;
+    url = "https://www.softmaker.net/down/softmaker-office-${edition}-${version}-amd64.tgz";
+  };
+
+  archive = "office${edition}.tar.lzma";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e11b6b25933f..2cd826536fc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25421,6 +25421,8 @@ in
 
   softmaker-office = callPackage ../applications/office/softmaker/softmaker_office.nix {};
 
+  softmaker-office-2018 = callPackage ../applications/office/softmaker/softmaker_office_2018.nix {};
+
   spacegun = callPackage ../applications/networking/cluster/spacegun {};
 
   stride = callPackage ../applications/networking/instant-messengers/stride { };
