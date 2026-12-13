From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] tcping-rs: allow local networking on darwin
Date: Sun, 13 Dec 2026 20:07:02 +0000
Message-ID: <601988.patch.7a607a5aaf22@nixpkgs.nixlore.dev>
In-Reply-To: <601988@nixpkgs.nixlore.dev>
References: <601988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601988/commits/7a607a5aaf2257a91aa80e2a68cd6d8b723c1b83
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcping-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
index 2429974e7b83..8dc5a6bbc6b6 100644
--- a/pkgs/by-name/tc/tcping-rs/package.nix
+++ b/pkgs/by-name/tc/tcping-rs/package.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-O94qItpOhLyWxdj7TXljacMbufbYGZw4F5FRS/o7qME=";
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     # This test requires external network access
     "--skip=resolve_domain"
