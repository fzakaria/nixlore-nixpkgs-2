From: "Andrew" <Andrew@Kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vagrant: allow un-disabling of version check
Date: Fri, 12 May 2023 04:37:25 +0000
Message-ID: <231409.patch.9e177809688a@nixpkgs.nixlore.dev>
In-Reply-To: <231409@nixpkgs.nixlore.dev>
References: <231409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231409/commits/9e177809688a1bdbe0a42fa35a9912556705608c
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/development/tools/vagrant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index 5db4a3d05ef3..3b03e4426ba6 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -80,7 +80,7 @@ in buildRubyGem rec {
     wrapProgram "$out/bin/vagrant" \
       --set GEM_PATH "${deps}/lib/ruby/gems/${ruby.version.libDir}" \
       --prefix PATH ':' ${pathAdditions} \
-      --set VAGRANT_CHECKPOINT_DISABLE '✓'
+      --set-default VAGRANT_CHECKPOINT_DISABLE 1
 
     mkdir -p "$out/vagrant-plugins/plugins.d"
     echo '{}' > "$out/vagrant-plugins/plugins.json"
