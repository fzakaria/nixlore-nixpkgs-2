From: "David McKay" <david@rawkode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-agent: init at 0.1.3
Date: Sat, 11 Jul 2020 21:46:15 +0000
Message-ID: <92965.patch.3a69249a4e30@nixpkgs.nixlore.dev>
In-Reply-To: <92965@nixpkgs.nixlore.dev>
References: <92965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92965/commits/3a69249a4e30d857658022061d985848991120c1
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yubikey-agent/default.nix | 35 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/yubikey-agent/default.nix

diff --git a/pkgs/tools/misc/yubikey-agent/default.nix b/pkgs/tools/misc/yubikey-agent/default.nix
new file mode 100644
index 000000000000..98716857dc70
--- /dev/null
+++ b/pkgs/tools/misc/yubikey-agent/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, buildGoModule, fetchFromGitHub, pcsclite }:
+
+
+buildGoModule rec {
+  pname = "yubikey-agent";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "FiloSottile";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "07gix5wrakn4z846zhvl66lzwx58djrfnn6m8v7vc69l9jr3kihr";
+  };
+
+  vendorSha256 = "1gn0w557w7cb9xd03sla6r389ncd3ik5bqwnrwzyb2imfpqwz58a";
+
+  buildInputs = [ pcsclite ];
+
+  buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
+
+  excludedPackages = "test";
+
+  # Permission Denied
+  # postPatch = ''
+  #   substituteInPlace ${stdenv.lib.getDev pcsclite}/include/PCSC/winscard.h \
+  #     --replace "pcsclite.h" "PCSC/pcsclite.h"
+  # '';
+
+  meta = with lib; {
+    description = "yubikey-agent is a seamless ssh-agent for YubiKeys.";
+    license = licenses.bsd3;
+    homepage = "https://github.com/FiloSottile/yubikey-agent";
+    maintainers = with maintainers; [ rawkode ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97114ad14f18..e4eb0a4f1a8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15423,6 +15423,8 @@ in
     inherit (darwin.apple_sdk.frameworks) PCSC;
   };
 
+  yubikey-agent = callPackage ../tools/misc/yubikey-agent { };
+
   yubikey-manager = callPackage ../tools/misc/yubikey-manager { };
 
   yubikey-manager-qt = libsForQt5.callPackage ../tools/misc/yubikey-manager-qt {
