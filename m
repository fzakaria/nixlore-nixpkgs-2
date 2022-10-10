From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! proxychains{,-ng}: swap priority 4 and 5 in get_config_path
Date: Mon, 10 Oct 2022 13:19:20 +0000
Message-ID: <195368.patch.9bd52cf47cf3@nixpkgs.nixlore.dev>
In-Reply-To: <195368@nixpkgs.nixlore.dev>
References: <195368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195368/commits/9bd52cf47cf37c153aee48bae05aa64d20f4f827
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/proxychains-ng/default.nix | 1 +
 pkgs/tools/networking/proxychains/default.nix    | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
index 4d652e810e5a..b94dcaf9518c 100644
--- a/pkgs/tools/networking/proxychains-ng/default.nix
+++ b/pkgs/tools/networking/proxychains-ng/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
       url = "https://github.com/rofl0r/proxychains-ng/commit/9b42da71f4df7b783cf07a58ffa095e293c43380.patch";
       sha256 = "sha256-tYv9XP51WtsjaoklwQk3D/MQceoOvtdMwBraECt6AXQ=";
     })
+    # https://github.com/NixOS/nixpkgs/issues/136093
     ./swap-priority-4-and-5-in-get_config_path.patch
   ];
 
diff --git a/pkgs/tools/networking/proxychains/default.nix b/pkgs/tools/networking/proxychains/default.nix
index 3acb95172eea..5cfb6f88f0d4 100644
--- a/pkgs/tools/networking/proxychains/default.nix
+++ b/pkgs/tools/networking/proxychains/default.nix
@@ -14,7 +14,10 @@ stdenv.mkDerivation rec {
     sha256 = "083xdg6fsn8c2ns93lvy794rixxq8va6jdf99w1z0xi4j7f1nyjw";
   };
 
-  patches = [ ./swap-priority-4-and-5-in-get_config_path.patch ];
+  patches = [
+    # https://github.com/NixOS/nixpkgs/issues/136093
+    ./swap-priority-4-and-5-in-get_config_path.patch
+  ];
 
   postPatch = ''
     # Suppress compiler warning. Remove it when upstream fix arrives
