From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sing-box: set ldflags to embed version info
Date: Fri, 17 Mar 2023 07:46:09 +0000
Message-ID: <221613.patch.30a52ec2c261@nixpkgs.nixlore.dev>
In-Reply-To: <221613@nixpkgs.nixlore.dev>
References: <221613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221613/commits/30a52ec2c261f86c7374ebc7668025c17202d8c9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sing-box/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/sing-box/default.nix b/pkgs/tools/networking/sing-box/default.nix
index 0796e5dfab54..51834785c73a 100644
--- a/pkgs/tools/networking/sing-box/default.nix
+++ b/pkgs/tools/networking/sing-box/default.nix
@@ -38,6 +38,10 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  ldflags = [
+    "-X=github.com/sagernet/sing-box/constant.Version=${version}"
+  ];
+
   postInstall = let emulator = stdenv.hostPlatform.emulator buildPackages; in ''
     installShellCompletion --cmd sing-box \
       --bash <(${emulator} $out/bin/sing-box completion bash) \
