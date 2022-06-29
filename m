From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libstrangle: support 32bit via implicit layer
Date: Wed, 29 Jun 2022 22:44:45 +0000
Message-ID: <179636.patch.5194de18eed2@nixpkgs.nixlore.dev>
In-Reply-To: <179636@nixpkgs.nixlore.dev>
References: <179636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179636/commits/5194de18eed275df9cec6635cf2435ffe0940b37
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/libstrangle/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/libstrangle/default.nix b/pkgs/tools/X11/libstrangle/default.nix
index e0d28dfde329..037c878bd12e 100644
--- a/pkgs/tools/X11/libstrangle/default.nix
+++ b/pkgs/tools/X11/libstrangle/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
     substituteAllInPlace src/stranglevk.sh
   '';
   postInstall = ''
+    substitute $out/share/vulkan/implicit_layer.d/libstrangle_vk.json $out/share/vulkan/implicit_layer.d/libstrangle_vk.x86.json \
+      --replace "libstrangle_vk.so" "$out/lib/libstrangle/lib32/libstrangle_vk.so"
     substituteInPlace $out/share/vulkan/implicit_layer.d/libstrangle_vk.json \
       --replace "libstrangle_vk.so" "$out/lib/libstrangle/lib64/libstrangle_vk.so"
   '';
