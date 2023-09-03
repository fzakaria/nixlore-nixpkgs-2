From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bindle: drop .cargo/config
Date: Sun, 03 Sep 2023 13:14:23 +0000
Message-ID: <253124.patch.0a573e5589a5@nixpkgs.nixlore.dev>
In-Reply-To: <253124@nixpkgs.nixlore.dev>
References: <253124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253124/commits/0a573e5589a5ae0ee3158ca8363821308c11d73c
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bindle/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/bindle/default.nix b/pkgs/servers/bindle/default.nix
index 4e9689eb9e36c..1544a70e98fb4 100644
--- a/pkgs/servers/bindle/default.nix
+++ b/pkgs/servers/bindle/default.nix
@@ -11,6 +11,10 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-xehn74fqP0tEtP4Qy9TRGv+P2QoHZLxRHzGoY5cQuv0=";
   };
 
+  postPatch = ''
+    rm .cargo/config
+  '';
+
   doCheck = false; # Tests require a network
 
   nativeBuildInputs = [ pkg-config ];
