From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: init at 1.18.0-rc1-1
Date: Mon, 26 Dec 2022 05:05:57 +0000
Message-ID: <207796.patch.551803cc8411@nixpkgs.nixlore.dev>
In-Reply-To: <207796@nixpkgs.nixlore.dev>
References: <207796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207796/commits/551803cc84110f3256f3b189c24a3521da5bdc60
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we are packaging a self described, soft fork, it seems apt to reuse
the existing gitea build infrastructure. It works, so we have just used
overrideAttrs to inject a different pname, version, src, meta, and fixup
the binary name.

Fixes #207601
---
 .../version-management/forgejo/default.nix    | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/version-management/forgejo/default.nix

diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
new file mode 100644
index 000000000000..2d7a92c82ccd
--- /dev/null
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -0,0 +1,24 @@
+{ fetchurl, gitea, lib }:
+
+gitea.overrideAttrs (old: rec {
+  pname = "forgejo";
+  version = "1.18.0-rc1-1";
+
+  src = fetchurl {
+    name = "${pname}-src-${version}.tar.gz";
+    url = "https://codeberg.org/attachments/976c426a-3e04-49ff-9762-47fab50624a3";
+    hash = "sha256-kreBMHlMVB1UeG67zMbszGrgjaROateCRswH7GrKnEw=";
+  };
+
+  postInstall = old.postInstall + ''
+    mv $out/bin/{${old.pname},${pname}}
+  '';
+
+  meta = with lib; {
+    description = "A self-hosted lightweight software forge";
+    homepage = "https://forgejo.org";
+    changelog = "https://codeberg.org/${pname}/${pname}/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ urandom ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 271505dac835..4e1f759f2f21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7469,6 +7469,8 @@ with pkgs;
 
   gitea = callPackage ../applications/version-management/gitea { };
 
+  forgejo = callPackage ../applications/version-management/forgejo {};
+
   gokart = callPackage ../development/tools/gokart { };
 
   gl2ps = callPackage ../development/libraries/gl2ps { };
