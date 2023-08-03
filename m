From: "Rajesh Rajendran" <rjshrjndrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgnord: Dynamic configuration path
Date: Thu, 03 Aug 2023 09:47:43 +0000
Message-ID: <246942.patch.2ecd7a834c67@nixpkgs.nixlore.dev>
In-Reply-To: <246942@nixpkgs.nixlore.dev>
References: <246942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246942/commits/2ecd7a834c67e7fd3a7e609640941e227f0964f9
X-GitHub-Login: rjshrjndrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/wgnord/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
index a85c318c65d7..39dafb7a00f3 100644
--- a/pkgs/applications/networking/wgnord/default.nix
+++ b/pkgs/applications/networking/wgnord/default.nix
@@ -24,6 +24,7 @@ resholve.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace wgnord \
+      --replace 'conf_dir=/var/lib/wgnord' "conf_dir=$out/share" \
       --replace '$conf_dir/countries.txt' "$out/share/countries.txt" \
       --replace '$conf_dir/countries_iso31662.txt' "$out/share/countries_iso31662.txt"
   '';
