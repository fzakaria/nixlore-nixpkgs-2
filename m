From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atsi: init at 0.0.11
Date: Thu, 04 Aug 2022 08:02:39 +0000
Message-ID: <185105.patch.7d0f35d71e74@nixpkgs.nixlore.dev>
In-Reply-To: <185105@nixpkgs.nixlore.dev>
References: <185105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185105/commits/7d0f35d71e7465b55813c10f245fd65ec321d021
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/atsi/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/misc/atsi/default.nix

diff --git a/pkgs/tools/misc/atsi/default.nix b/pkgs/tools/misc/atsi/default.nix
new file mode 100644
index 000000000000..73133be36e33
--- /dev/null
+++ b/pkgs/tools/misc/atsi/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, openssl
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "atsi";
+  version = "0.0.11";
+
+  src = fetchFromGitHub {
+    owner = "queer";
+    repo = pname;
+    rev = "0baf045c4de4862943e10d9a7bc28881f4706c71";
+    sha256 = "sha256-k0kD98MHN6AuX+W8VeiX6ExyaLTTZlE4/+5nQQF/x/g=";
+  };
+
+  cargoSha256 = "sha256-Wsiyq57gwO6aZIzIj3YVJ5d/FFcqn1D5xGAIz+ZFh7w=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = with lib; {
+    description = "Instant rootless Alpine shells";
+    homepage = "https://github.com/queer/atsi";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97690ce0b1f3..d3c2b10c7d1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -244,6 +244,8 @@ with pkgs;
 
   _0x =  callPackage ../tools/misc/0x { };
 
+  atsi = callPackage ../tools/misc/atsi { };
+
   atuin = callPackage ../tools/misc/atuin {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
