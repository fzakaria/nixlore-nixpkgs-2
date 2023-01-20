From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsmtp: fix build
Date: Fri, 20 Jan 2023 06:13:36 +0000
Message-ID: <211726.patch.94d3d94a57cf@nixpkgs.nixlore.dev>
In-Reply-To: <211726@nixpkgs.nixlore.dev>
References: <211726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211726/commits/94d3d94a57cfa9077500116e7bf72174f1b563b6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/vsmtp/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/mail/vsmtp/default.nix b/pkgs/servers/mail/vsmtp/default.nix
index f9b595ec8f9e..521e6dafd834 100644
--- a/pkgs/servers/mail/vsmtp/default.nix
+++ b/pkgs/servers/mail/vsmtp/default.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, fetchpatch
 , installShellFiles
 , testers
 , vsmtp
@@ -17,6 +18,16 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-uyu2NpHFDqJDcfQukG6TdRH7KuZnrYTULvLiABdvAog=";
   };
 
+  patches = [
+    # https://github.com/viridIT/vSMTP/pull/952
+    # treewide: set GIT_HASH to unknown if git rev-parse HEAD fails
+    (fetchpatch {
+      url = "https://github.com/viridIT/vSMTP/commit/0ac4820c079e459f515825dfb451980119eaae9e.patch";
+      includes = [ "src/vsmtp/vsmtp-core/build.rs" "src/vqueue/build.rs" ];
+      hash = "sha256-kGjXsVokP6039rksaxw1EM/0zOlKIus1EaIEsFJvLE8=";
+    })
+  ];
+
   cargoHash = "sha256-A0Q6ciZJL13VzJgZIWZalrRElSNGHUN/9b8Csj4Tdak=";
 
   nativeBuildInputs = [ installShellFiles ];
