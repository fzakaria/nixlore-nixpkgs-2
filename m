From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] changie: skip flaky test
Date: Wed, 21 Sep 2022 13:50:26 +0000
Message-ID: <192250.patch.6fd770a1fead@nixpkgs.nixlore.dev>
In-Reply-To: <192250@nixpkgs.nixlore.dev>
References: <192250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192250/commits/6fd770a1fead52798ebf87c454f53911bbcdb98b
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/changie/default.nix           |  2 ++
 pkgs/development/tools/changie/skip-flaky-test.patch | 10 ++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/tools/changie/skip-flaky-test.patch

diff --git a/pkgs/development/tools/changie/default.nix b/pkgs/development/tools/changie/default.nix
index e9de84c20ad7..e2a9bed25099 100644
--- a/pkgs/development/tools/changie/default.nix
+++ b/pkgs/development/tools/changie/default.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-9Cpyemq/f62rVMvGwOtgDGd9XllvICXL2dqNwUoFQmg=";
 
+  patches = [ ./skip-flaky-test.patch ];
+
   ldflags = [ "-s" "-w" "-X=main.version=${version}" ];
 
   meta = with lib; {
diff --git a/pkgs/development/tools/changie/skip-flaky-test.patch b/pkgs/development/tools/changie/skip-flaky-test.patch
new file mode 100644
index 000000000000..48c038ecf624
--- /dev/null
+++ b/pkgs/development/tools/changie/skip-flaky-test.patch
@@ -0,0 +1,10 @@
+--- a/core/change_test.go
++++ b/core/change_test.go
+@@ -353,6 +353,7 @@ var _ = Describe("Change ask prompts", func() {
+ 	})
+ 
+ 	It("gets error for invalid body", func() {
++		Skip("")
+ 		var min int64 = 5
+ 		submitFailed := false
+ 		config := Config{
