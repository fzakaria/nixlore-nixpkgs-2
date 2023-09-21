From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] libplacebo: enable libunwind on Darwin
Date: Thu, 21 Sep 2023 22:34:35 +0000
Message-ID: <256590.patch.22c7d1e244bb@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/22c7d1e244bb6f1876fb74595801c3dd9eacff44
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libplacebo/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
index 5759d9bed505..4a33828f81fe 100644
--- a/pkgs/development/libraries/libplacebo/default.nix
+++ b/pkgs/development/libraries/libplacebo/default.nix
@@ -59,8 +59,6 @@ stdenv.mkDerivation rec {
     (mesonEnable "glslang" false) # rely on shaderc for GLSL compilation instead
     (mesonEnable "vk-proc-addr" vulkanSupport)
     (mesonOption "vulkan-registry" "${vulkan-headers}/share/vulkan/registry/vk.xml")
-  ] ++ optionals stdenv.isDarwin [
-    (mesonEnable "unwind" false) # libplacebo doesn’t build with `darwin.libunwind`
   ];
 
   postPatch = ''
