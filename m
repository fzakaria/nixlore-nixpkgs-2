From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ipset: extend meta
Date: Fri, 08 Oct 2021 15:48:13 +0000
Message-ID: <140994.patch.e2f52a3c1f29@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/e2f52a3c1f2951edbf9cdddb9470ddc69d191a67
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ipset/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/ipset/default.nix b/pkgs/os-specific/linux/ipset/default.nix
index a116aef7920a..e04f9013c3b0 100644
--- a/pkgs/os-specific/linux/ipset/default.nix
+++ b/pkgs/os-specific/linux/ipset/default.nix
@@ -19,5 +19,12 @@ stdenv.mkDerivation rec {
     description = "Administration tool for IP sets";
     license = licenses.gpl2;
     platforms = platforms.linux;
+    longDescription = ''
+      IP sets are a framework inside the Linux 2.4.x and later kernel,
+      which can be administered by the ipset utility.
+      Depending on the type, currently an IP set may store IP addresses,
+      (TCP/UDP) port numbers or IP addresses with MAC addresses in a way,
+      which ensures lightning speed when matching an entry against a set.
+    '';
   };
 }
