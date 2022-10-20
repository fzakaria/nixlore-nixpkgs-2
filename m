From: "Emile" <git@emile.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goatcounter: init at v2.3.0
Date: Thu, 20 Oct 2022 21:30:15 +0000
Message-ID: <196980.patch.8569e7da71f7@nixpkgs.nixlore.dev>
In-Reply-To: <196980@nixpkgs.nixlore.dev>
References: <196980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196980/commits/8569e7da71f71b4f26ecf86f5ede47db5a0ad08d
X-GitHub-Login: HanEmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/goatcounter/default.nix | 35 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/goatcounter/default.nix

diff --git a/pkgs/tools/misc/goatcounter/default.nix b/pkgs/tools/misc/goatcounter/default.nix
new file mode 100644
index 000000000000..0469b8b8dd32
--- /dev/null
+++ b/pkgs/tools/misc/goatcounter/default.nix
@@ -0,0 +1,35 @@
+{ lib
+ , buildGoModule
+ , fetchFromGitHub
+ }:
+
+ buildGoModule rec {
+   pname = "goatcounter";
+   version = "v2.3.0";
+
+   src = fetchFromGitHub {
+     owner = "arp242";
+     repo = pname;
+     rev = version;
+     sha256 = "sha256-LzZNUZDgMFy6CYzfc57YNPJY8O5xROZLSFm85GCZIFM";
+   };
+
+   vendorSha256 = "sha256-0nbDxvhs3qA6qbibezJ3H9fgPQh0GHbSHMcMF5OiXMg=";
+
+   modRoot = ".";
+
+   doCheck = false;
+
+   meta = with lib; {
+     description = "Easy web analytics. No tracking of personal data.";
+     longDescription = ''
+         GoatCounter is an open source web analytics platform available as a hosted
+         service (free for non-commercial use) or self-hosted app. It aims to offer easy
+         to use and meaningful privacy-friendly web analytics as an alternative to
+         Google Analytics or Matomo.
+     '';
+     homepage = "https://github.com/arp242/goatcounter";
+     license = licenses.eupl12;
+     maintainers = with maintainers; [ hanemile ];
+   };
+ }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 157d2d92f476..6a3b57bb8710 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7267,6 +7267,8 @@ with pkgs;
   # rename to upower-notify?
   go-upower-notify = callPackage ../tools/misc/upower-notify { };
 
+  goatcounter = callPackage ../tools/misc/goatcounter { };
+
   goattracker = callPackage ../applications/audio/goattracker { };
 
   goattracker-stereo = callPackage ../applications/audio/goattracker {
