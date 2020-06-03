From: "Andreas Wiese" <aw-nixos@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sogo: add support for SMTP-STARTTLS/SMTP-SSL
Date: Wed, 03 Jun 2020 07:36:04 +0000
Message-ID: <89390.patch.fd6fbf408d1b@nixpkgs.nixlore.dev>
In-Reply-To: <89390@nixpkgs.nixlore.dev>
References: <89390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89390/commits/fd6fbf408d1be3854528354b1523dcf38d04495f
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/sogo/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/web-apps/sogo/default.nix b/pkgs/servers/web-apps/sogo/default.nix
index 3e78b5d9d436..06631a0daab9 100644
--- a/pkgs/servers/web-apps/sogo/default.nix
+++ b/pkgs/servers/web-apps/sogo/default.nix
@@ -20,6 +20,11 @@
       url = "https://sources.debian.org/data/main/s/sogo/4.3.0-1/debian/patches/0005-Remove-build-date.patch";
       sha256 = "0lrh3bkfj3r0brahfkyb0g7zx7r2jjd5cxzjl43nqla0fs09wsh8";
     })
+    # SSL/STARTTLS support for SMTP; merged upstream, will be available in next official release
+    (fetchpatch {
+      url = "https://github.com/inverse-inc/sogo/commit/589cfaa2f4957b7b528e80ddc7cf7befbd890e47.diff";
+      sha256 = "151dmp02qqzgm5y3mv37p8bi1j4mcvdn9lws64c69fdwm1q9hjp2";
+    })
   ];
 
   postPatch = ''
