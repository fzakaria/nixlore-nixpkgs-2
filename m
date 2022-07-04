From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/57] nixosTests.adguardhome: Use module based runner
Date: Mon, 04 Jul 2022 02:12:55 +0000
Message-ID: <180071.patch.58670e975462@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/58670e975462f5bd060f003cb7672b1708fb6726
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/adguardhome.nix | 2 +-
 nixos/tests/all-tests.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
index ddbe8ff9c117..1a220f996998 100644
--- a/nixos/tests/adguardhome.nix
+++ b/nixos/tests/adguardhome.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix {
+{
   name = "adguardhome";
 
   nodes = {
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1d573d2512bf..0d0869bc0a62 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -46,7 +46,7 @@ let
 in {
   _3proxy = runTest ./3proxy.nix;
   acme = runTest ./acme.nix;
-  adguardhome = handleTest ./adguardhome.nix {};
+  adguardhome = runTest ./adguardhome.nix;
   aesmd = handleTest ./aesmd.nix {};
   agate = handleTest ./web-servers/agate.nix {};
   agda = handleTest ./agda.nix {};
