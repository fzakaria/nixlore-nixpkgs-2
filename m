From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: fix build on machines where glibc does not provide L1 cache size
Date: Sat, 12 Mar 2022 15:06:04 +0000
Message-ID: <163854.patch.97aca2672b32@nixpkgs.nixlore.dev>
In-Reply-To: <163854@nixpkgs.nixlore.dev>
References: <163854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163854/commits/97aca2672b3255ee45eee4a2b062d67d91917553
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/bind/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index 2601266f4d74..4b6ab2ade244 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./dont-keep-configure-flags.patch
+    # https://gitlab.isc.org/isc-projects/bind9/-/merge_requests/5771
+    (fetchurl {
+      url = "https://gitlab.isc.org/isc-projects/bind9/-/commit/b465b29eaf5ad8b8882debff1f993b8288617f22.patch";
+      sha256 = "sha256-mjbvGs99Xs44mjMq40NmE0AEPZFETsi6317RR+LngLU=";
+    })
   ];
 
   nativeBuildInputs = [ perl pkg-config ];
