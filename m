From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/tests/home-assistant: test module-based component loading
Date: Sat, 29 Jan 2022 00:29:39 +0000
Message-ID: <157213.patch.4b47eaee4dda@nixpkgs.nixlore.dev>
In-Reply-To: <157213@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213/commits/4b47eaee4ddabffc96a0f368a09670c46c93945f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/home-assistant.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
index 75a16ef8b556..3675d75b1359 100644
--- a/nixos/tests/home-assistant.nix
+++ b/nixos/tests/home-assistant.nix
@@ -34,6 +34,11 @@ in {
         doInstallCheck = false;
       });
 
+      # tests loading components from the module
+      extraComponents = [
+        "wake_on_lan"
+      ];
+
       config = {
         homeassistant = {
           name = "Home";
@@ -69,7 +74,6 @@ in {
         # set up a wake-on-lan switch to test capset capability required
         # for the ping suid wrapper
         # https://www.home-assistant.io/integrations/wake_on_lan/
-        wake_on_lan = {};
         switch = [ {
           platform = "wake_on_lan";
           mac = "00:11:22:33:44:55";
