From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lensm: init at 0.0.2
Date: Thu, 21 Jul 2022 02:19:03 +0000
Message-ID: <182296.patch.371a091cce36@nixpkgs.nixlore.dev>
In-Reply-To: <182296@nixpkgs.nixlore.dev>
References: <182296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182296/commits/371a091cce36387ff4f033f5045b3a3331d57b61
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/lensm/default.nix | 57 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/tools/lensm/default.nix

diff --git a/pkgs/development/tools/lensm/default.nix b/pkgs/development/tools/lensm/default.nix
new file mode 100644
index 000000000000..df3c5576842e
--- /dev/null
+++ b/pkgs/development/tools/lensm/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pkg-config
+, vulkan-headers
+, libX11
+, libGL
+, libxkbcommon
+, libXcursor
+, libXfixes
+, wayland
+, x11Support ? true
+, waylandSupport ? true
+, nix-update-script
+, stdenv
+}:
+
+buildGoModule rec {
+  pname = "lensm";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "loov";
+    repo = "lensm";
+    rev = "v${version}";
+    sha256 = "sha256-v4C2ZCJUUKRfnaFoL9wu9hzZk84NIPjRo3DAL7kM2Bw=";
+  };
+
+  vendorSha256 = "sha256-TMvIh+iBW22Xt+y6S92Cdvk3cMLEE6TXyBgxwEbEros=";
+
+  tags = lib.optionals (!x11Support) [ "nox11" ] ++ lib.optionals (!waylandSupport) [ "nowayland" ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    let
+      x11Deps = [ libX11 libXcursor libXfixes ];
+      waylandDeps = [ wayland ];
+    in
+    [ vulkan-headers libGL libxkbcommon ]
+    ++ lib.optionals x11Support x11Deps
+    ++ lib.optionals waylandSupport waylandDeps;
+
+  passthru.updateScript = nix-update-script { attrPath = pname; };
+
+  meta = with lib; {
+    # gioui.org/internal/cocoainit fails with:
+    #  fatal error: could not build module 'CoreFoundation'
+    # even when it's included as dependency.
+    broken = stdenv.isDarwin;
+
+    description = "Go assembly and source viewer";
+    homepage = "https://github.com/loov/lensm";
+    license = licenses.mit;
+    maintainers = with maintainers; [ viraptor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4221ad132814..e5b892dc9b5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16161,6 +16161,8 @@ with pkgs;
 
   lenmus = callPackage ../applications/misc/lenmus { };
 
+  lensm = callPackage ../development/tools/lensm { };
+
   libtool = libtool_2;
 
   libtool_1_5 = callPackage ../development/tools/misc/libtool { };
