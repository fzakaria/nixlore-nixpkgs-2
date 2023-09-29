From: "P. R. d. O." <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thedesk: remove original binary from package
Date: Fri, 29 Sep 2023 18:05:53 +0000
Message-ID: <258075.patch.b2879b78cc89@nixpkgs.nixlore.dev>
In-Reply-To: <258075@nixpkgs.nixlore.dev>
References: <258075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258075/commits/b2879b78cc8953252b1ec9edfb9652e55ce23eff
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/thedesk/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/thedesk/default.nix b/pkgs/applications/misc/thedesk/default.nix
index 5d704acb2351..faf32c96a19e 100644
--- a/pkgs/applications/misc/thedesk/default.nix
+++ b/pkgs/applications/misc/thedesk/default.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
     mv usr $out
     mv opt $out
 
+    # binary is not used and probably vulnerable to CVE(s)
+    rm $out/opt/TheDesk/thedesk
+
     substituteInPlace $out/share/applications/thedesk.desktop \
       --replace '/opt/TheDesk' $out/bin
 
