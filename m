From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg.xorgserver: apply patch fixing crashes
Date: Sun, 01 May 2022 09:43:08 +0000
Message-ID: <171113.patch.1b1de06df2eb@nixpkgs.nixlore.dev>
In-Reply-To: <171113@nixpkgs.nixlore.dev>
References: <171113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171113/commits/1b1de06df2ebeff2c402c38375e181aba60fd524
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It helped the upstream submitter, so it will likely help others, too.
And hopefully more often than break their setup.
---
 pkgs/servers/x11/xorg/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index d58a3c929aaa..c8c63bb9ebca 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -668,6 +668,13 @@ self: super:
           #
           # We set it to /var/log which can't be touched from inside the sandbox causing the build to hard-fail
           ./dont-create-logdir-during-build.patch
+
+          # https://github.com/NixOS/nixpkgs/issues/170856
+          # https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/869
+          (fetchpatch {
+            url = "https://gitlab.freedesktop.org/xorg/xserver/-/commit/1743d735ea1ecb6ac9464f78f336cd5c56e83cd7.diff";
+            sha256 = "GVBTh6/p+WpZQAD8ivaZ55iGKjZ1kVyucRnIQtZGrLc=";
+          })
         ];
         buildInputs = commonBuildInputs ++ [ libdrm mesa ];
         propagatedBuildInputs = attrs.propagatedBuildInputs or [] ++ [ libpciaccess libepoxy ] ++ commonPropagatedBuildInputs ++ lib.optionals stdenv.isLinux [
