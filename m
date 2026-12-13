From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] chirpstack-packet-multiplexer: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:07:05 +0000
Message-ID: <601988.patch.430f7df233f7@nixpkgs.nixlore.dev>
In-Reply-To: <601988@nixpkgs.nixlore.dev>
References: <601988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601988/commits/430f7df233f7a8f21274c2e9cd5a17467ba88835
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix b/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
index a87e8f11759a..05cc0caef17f 100644
--- a/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
+++ b/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-DUPhgDfJQ6BhhgiBhYr6qtO8hjB1KcOXlFSbvjo1PHk=";
 
+  __darwinAllowLocalNetworking = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   doInstallCheck = true;
