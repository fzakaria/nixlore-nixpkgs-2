From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] nix-template-rpm: mark as broken
Date: Wed, 26 May 2021 14:48:08 +0000
Message-ID: <124504.patch.a104a150b6d6@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/a104a150b6d6339294c9d8adac04377cfa283d1f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rpm` is no longer supported for Python 2.7 anymore. The script does not
work with Python 3 as-is. Since this hasn't been touched since 2018, I'm
assuming it is abandoned and won't invest any extra time into getting it
working again.
---
 pkgs/build-support/templaterpm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/templaterpm/default.nix b/pkgs/build-support/templaterpm/default.nix
index efe70efe6c44..fb047234ece8 100644
--- a/pkgs/build-support/templaterpm/default.nix
+++ b/pkgs/build-support/templaterpm/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation {
     '';
 
   meta = with lib; {
+    # Needs to be ported to python3 since rpm doesn't work with 2.7 anymore.
+    broken = true;
     description = "Create templates of nix expressions from RPM .spec files";
     maintainers = with maintainers; [ tstrobel ];
     platforms = platforms.unix;
