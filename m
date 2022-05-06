From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] infnoise: Also build and install tools
Date: Fri, 06 May 2022 07:40:08 +0000
Message-ID: <171778.patch.d7432b815d0e@nixpkgs.nixlore.dev>
In-Reply-To: <171778@nixpkgs.nixlore.dev>
References: <171778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171778/commits/d7432b815d0e08634d0a5e4f56f42fc18cbd38e9
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/infnoise/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/misc/drivers/infnoise/default.nix b/pkgs/misc/drivers/infnoise/default.nix
index 6353b2791763..47ff00459923 100644
--- a/pkgs/misc/drivers/infnoise/default.nix
+++ b/pkgs/misc/drivers/infnoise/default.nix
@@ -36,6 +36,12 @@ stdenv.mkDerivation rec {
     substituteInPlace init_scripts/infnoise.service --replace "/usr/local" "$out"
   '';
 
+  postInstall = ''
+    make -C tools
+    find ./tools/ -executable -type f -exec \
+      sh -c "install -Dm755 {} $out/bin/infnoise-\$(basename {})" \;
+  '';
+
   passthru = {
     tests.version = testers.testVersion { package = infnoise; };
   };
