From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] bitw: un-???
Date: Fri, 14 Jul 2023 21:51:23 +0000
Message-ID: <243544.patch.1315de29d0ec@nixpkgs.nixlore.dev>
In-Reply-To: <243544@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544/commits/1315de29d0ece288398af38779b29a660c0cf16d
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bitw/default.nix |  2 --
 pkgs/tools/security/bitw/hacks.patch | 13 -------------
 2 files changed, 15 deletions(-)
 delete mode 100644 pkgs/tools/security/bitw/hacks.patch

diff --git a/pkgs/tools/security/bitw/default.nix b/pkgs/tools/security/bitw/default.nix
index 22f22f722bb7..ca209182e376 100644
--- a/pkgs/tools/security/bitw/default.nix
+++ b/pkgs/tools/security/bitw/default.nix
@@ -8,8 +8,6 @@ buildGoModule rec {
   # Requires connection to bitwarden.com.
   doCheck = false;
 
-  patches = [ ./hacks.patch ];
-
   src = fetchFromGitHub {
     owner = "mvdan";
     repo = "bitw";
diff --git a/pkgs/tools/security/bitw/hacks.patch b/pkgs/tools/security/bitw/hacks.patch
deleted file mode 100644
index 3bf13a81d344..000000000000
--- a/pkgs/tools/security/bitw/hacks.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/auth.go b/auth.go
-index 942feae..42c4381 100644
---- a/auth.go
-+++ b/auth.go
-@@ -69,7 +69,7 @@ func login(ctx context.Context, retryWithApiKey bool) error {
- 	}
- 
- 	var preLogin preLoginResponse
--	if err := jsonPOST(ctx, apiURL+"/accounts/prelogin", &preLogin, preLoginRequest{
-+	if err := jsonPOST(ctx, idtURL+"/accounts/prelogin", &preLogin, preLoginRequest{
- 		Email: email,
- 	}); err != nil {
- 		return fmt.Errorf("could not pre-login: %v", err)
