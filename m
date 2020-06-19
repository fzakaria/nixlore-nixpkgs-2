From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: patch CVE-2020-1711
Date: Fri, 19 Jun 2020 09:58:23 +0000
Message-ID: <91093.patch.f9fd435ad4e7@nixpkgs.nixlore.dev>
In-Reply-To: <91093@nixpkgs.nixlore.dev>
References: <91093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91093/commits/f9fd435ad4e7df2bd7227161a2dffdae4fa6718c
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 203ee1c7cc0e..ed12870c9f63 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -84,6 +84,11 @@ stdenv.mkDerivation rec {
       stripLen = 1;
       extraPrefix = "slirp/";
     })
+    (fetchpatch {
+      name = "CVE-2020-1711.patch";
+      url = "https://git.qemu.org/?p=qemu.git;a=patch;h=693fd2acdf14dd86c0bf852610f1c2cca80a74dc";
+      sha256 = "0dh09h6q26fm6691shvsbr2prrak8vcnpzlg4nlj57a1v7ndka8k";
+    })
     # patches listed at: https://nvd.nist.gov/vuln/detail/CVE-2020-7039
     (fetchpatch {
       name = "CVE-2020-7039-1.patch";
