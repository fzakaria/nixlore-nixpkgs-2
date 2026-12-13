From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] wstunnel: disable webtransport tests on darwin
Date: Sun, 13 Dec 2026 20:07:09 +0000
Message-ID: <601988.patch.eb872c0f8941@nixpkgs.nixlore.dev>
In-Reply-To: <601988@nixpkgs.nixlore.dev>
References: <601988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601988/commits/eb872c0f8941863786586c8ee073bc1d5e715efe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstunnel/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 4c11be5f2921..2e1e0f8c0967 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -3,6 +3,7 @@
   aws-lc,
   fetchFromGitHub,
   rustPlatform,
+  stdenv,
   nixosTests,
   pkg-config,
   nix-update-script,
@@ -40,6 +41,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Tries to launch a test container
     "--skip=tcp::tests::test_proxy_connection"
     "--skip=protocols::tcp::server::tests::test_proxy_connection"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # QUIC sessions cannot be opened in the Darwin sandbox
+    "--skip=test_integrations::test_tcp_tunnel_webtransport"
+    "--skip=test_integrations::test_udp_tunnel_webtransport"
   ];
 
   passthru = {
