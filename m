From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/38] nixosTests.adguardhome: Use module based runner
Date: Fri, 16 Sep 2022 18:44:44 +0000
Message-ID: <191540.patch.edf8be37af44@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/edf8be37af44fa214811c9165c4f45eef0fadd1c
X-GitHub-Login: roberth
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
index 463bab49e1bb..229886370cb1 100644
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
