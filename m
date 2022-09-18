From: "cafkafk" <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-weather: init at 0.15.7
Date: Sun, 18 Sep 2022 00:05:39 +0000
Message-ID: <191719.patch.14950d106ab2@nixpkgs.nixlore.dev>
In-Reply-To: <191719@nixpkgs.nixlore.dev>
References: <191719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191719/commits/14950d106ab2f91b081814a26cc973a419b3febb
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/go-weather/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/go-weather/default.nix

diff --git a/pkgs/applications/misc/go-weather/default.nix b/pkgs/applications/misc/go-weather/default.nix
new file mode 100644
index 000000000000..596dee6a544c
--- /dev/null
+++ b/pkgs/applications/misc/go-weather/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "go-weather";
+  version = "0.15.7";
+
+  src = fetchFromGitHub {
+    owner = "genuinetools";
+    repo = "weather";
+    rev = "v${version}";
+    sha256 = "sha256-FbXrCcJYXhq7A9XFIGWXxWA+wmH72mIGZGrAMnKr8/c=";
+  };
+
+  vendorSha256 = null;
+
+  meta = with lib; {
+    homepage = "https://github.com/genuinetools/weather";
+    description = "Weather via the command line";
+    longDescription = ''
+      Weather via the command line. Uses the darksky.net API so it's
+      super accurate. Also includes any current weather alerts in the output.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ cafkafk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60b755cd537a..504a2117ba6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12117,6 +12117,8 @@ with pkgs;
 
   globalprotect-openconnect = libsForQt5.callPackage ../tools/networking/globalprotect-openconnect { };
 
+  go-weather = callPackage ../applications/misc/go-weather { };
+
   ding-libs = callPackage ../tools/misc/ding-libs { };
 
   sssd = callPackage ../os-specific/linux/sssd {
