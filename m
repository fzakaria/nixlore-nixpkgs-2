From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bossa-arduino: init at 1.9.1-arduino2
Date: Mon, 15 Aug 2022 07:36:41 +0000
Message-ID: <186759.patch.4eb9655f71b5@nixpkgs.nixlore.dev>
In-Reply-To: <186759@nixpkgs.nixlore.dev>
References: <186759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186759/commits/4eb9655f71b5698847256cdd2ab3cbb3eea56abc
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/bossa/arduino.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/embedded/bossa/arduino.nix

diff --git a/pkgs/development/embedded/bossa/arduino.nix b/pkgs/development/embedded/bossa/arduino.nix
new file mode 100644
index 000000000000..04e483ff38b5
--- /dev/null
+++ b/pkgs/development/embedded/bossa/arduino.nix
@@ -0,0 +1,13 @@
+{ bossa, git, fetchFromGitHub }:
+
+bossa.overrideAttrs (attrs: rec {
+  pname = "bossa-arduino";
+  version = "1.9.1-arduino2";
+
+  src = fetchFromGitHub {
+    owner = "arduino";
+    repo = "BOSSA";
+    rev = version;
+    sha256 = "sha256-sBJ6QMd7cTClDnGCeOU0FT6IczEjqqRxCD7kef5GuY8=";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d407da45071..7db5cf845472 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16282,6 +16282,8 @@ with pkgs;
     wxGTK = wxGTK30;
   };
 
+  bossa-arduino = callPackage ../development/embedded/bossa/arduino.nix { };
+
   bob = callPackage ../development/tools/build-managers/bob { };
 
   buck = callPackage ../development/tools/build-managers/buck { };
