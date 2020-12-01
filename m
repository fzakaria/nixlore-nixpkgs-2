From: "jamesluke" <jamesluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: robuster wpa_supplicant cmd in install
Date: Tue, 01 Dec 2020 00:41:30 +0000
Message-ID: <105521.patch.5edb254ff3aa@nixpkgs.nixlore.dev>
In-Reply-To: <105521@nixpkgs.nixlore.dev>
References: <105521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105521/commits/5edb254ff3aa080d1091e6ec446fdfb97dabd794
X-GitHub-Login: jamesluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old command only worked from a root shell. If one used 'sudo' under a user shell, one would get the error "/dev/fd/xx: No such file or directory". This new command works when run as root, user w/ sudo, and root w/ sudo.
---
 nixos/doc/manual/installation/installing.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 6df1d8303483..fc07f031053a 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -64,8 +64,8 @@
 
    <para>
     To manually configure the wifi on the minimal installer, run
-    <command>wpa_supplicant -B -i interface -c &lt;(wpa_passphrase 'SSID'
-    'key')</command>.
+    <command>wpa_passphrase '<replaceable>SSID</replaceable>' '<replaceable>key</replaceable>'
+     | sudo wpa_supplicant -B -i <replaceable>interface</replaceable> -c /dev/stdin</command>.
    </para>
 
    <para>
