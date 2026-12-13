From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/80] ffuf: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:07 +0000
Message-ID: <601985.patch.b5f0348ac6cd@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/b5f0348ac6cd1d66c8ace85ba6a0306b710385bd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffuf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ff/ffuf/package.nix b/pkgs/by-name/ff/ffuf/package.nix
index a9126d473022..6dbb2966f623 100644
--- a/pkgs/by-name/ff/ffuf/package.nix
+++ b/pkgs/by-name/ff/ffuf/package.nix
@@ -30,6 +30,8 @@ buildGoModule (finalAttrs: {
 
   versionCheckProgramArg = "-V";
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     # These integration tests require a local server
     "-skip=^(TestE2E_JSONOutput|TestE2E_DefaultMatcher|TestE2E_MatcherSuppressesDefault)$"
