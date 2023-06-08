From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-bin-unwrapped: patch future glxtest/vaapitest binaries
Date: Thu, 08 Jun 2023 11:34:53 +0000
Message-ID: <236634.patch.eea40d2fb809@nixpkgs.nixlore.dev>
In-Reply-To: <236634@nixpkgs.nixlore.dev>
References: <236634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236634/commits/eea40d2fb8093fb46a3ddde6144cace7f7481634
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as commit e0a901b1e029.  It seems very likely that thunderbird
will also need this once it reaches version >= 114 (not for months).

(cherry picked from commit 125277ff467578fe48918a4d0a24b9586693fdf7)
---
 .../networking/mailreaders/thunderbird-bin/default.nix         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index 557f7168c591..6b71de09abee 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -173,7 +173,8 @@ stdenv.mkDerivation {
 
       for executable in \
         thunderbird thunderbird-bin plugin-container \
-        updater crashreporter webapprt-stub
+        updater crashreporter webapprt-stub \
+        glxtest vaapitest
       do
         if [ -e "$out/usr/lib/thunderbird-bin-${version}/$executable" ]; then
           patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
