From: "Andrew Kvalheim" <Andrew@Kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vagrant: disable version check
Date: Fri, 12 May 2023 04:37:24 +0000
Message-ID: <231409.patch.550de0a2df03@nixpkgs.nixlore.dev>
In-Reply-To: <231409@nixpkgs.nixlore.dev>
References: <231409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231409/commits/550de0a2df0354a4f323f8dd80654475566a8d1a
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silences messages such as:

> A new version of Vagrant is available: 2.3.4 (installed version: 2.2.19)!

Documentation: https://developer.hashicorp.com/vagrant/docs/v2.2.19/other/environmental-variables#vagrant_checkpoint_disable
---
 pkgs/development/tools/vagrant/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
index 95b18eb72b52..5db4a3d05ef3 100644
--- a/pkgs/development/tools/vagrant/default.nix
+++ b/pkgs/development/tools/vagrant/default.nix
@@ -79,7 +79,8 @@ in buildRubyGem rec {
     in ''
     wrapProgram "$out/bin/vagrant" \
       --set GEM_PATH "${deps}/lib/ruby/gems/${ruby.version.libDir}" \
-      --prefix PATH ':' ${pathAdditions}
+      --prefix PATH ':' ${pathAdditions} \
+      --set VAGRANT_CHECKPOINT_DISABLE '✓'
 
     mkdir -p "$out/vagrant-plugins/plugins.d"
     echo '{}' > "$out/vagrant-plugins/plugins.json"
