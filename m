From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squid: enable parallel building
Date: Fri, 30 Sep 2022 17:02:57 +0000
Message-ID: <193743.patch.cb00d96e5aec@nixpkgs.nixlore.dev>
In-Reply-To: <193743@nixpkgs.nixlore.dev>
References: <193743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193743/commits/cb00d96e5aec17d775378836485acddab5667ef3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/squid/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
index 19bfa152c023..41073e8cc839 100644
--- a/pkgs/servers/squid/default.nix
+++ b/pkgs/servers/squid/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     perl openldap db cyrus_sasl expat libxml2 openssl
   ] ++ lib.optionals stdenv.isLinux [ libcap pam systemd ];
 
+  enableParallelBuilding = true;
+
   configureFlags = [
     "--enable-ipv6"
     "--disable-strict-error-checking"
