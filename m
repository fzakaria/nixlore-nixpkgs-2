From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] bitw: ???
Date: Fri, 14 Jul 2023 21:51:21 +0000
Message-ID: <243544.patch.5d4141c8736f@nixpkgs.nixlore.dev>
In-Reply-To: <243544@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544/commits/5d4141c8736f9c71d0c2af1586ea25d8bf11b54e
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bitw/default.nix |  2 ++
 pkgs/tools/security/bitw/hacks.patch | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/tools/security/bitw/hacks.patch

diff --git a/pkgs/tools/security/bitw/default.nix b/pkgs/tools/security/bitw/default.nix
index ca209182e376..22f22f722bb7 100644
--- a/pkgs/tools/security/bitw/default.nix
+++ b/pkgs/tools/security/bitw/default.nix
@@ -8,6 +8,8 @@ buildGoModule rec {
   # Requires connection to bitwarden.com.
   doCheck = false;
 
+  patches = [ ./hacks.patch ];
+
   src = fetchFromGitHub {
     owner = "mvdan";
     repo = "bitw";
diff --git a/pkgs/tools/security/bitw/hacks.patch b/pkgs/tools/security/bitw/hacks.patch
new file mode 100644
index 000000000000..3bf13a81d344
--- /dev/null
+++ b/pkgs/tools/security/bitw/hacks.patch
@@ -0,0 +1,13 @@
+diff --git a/auth.go b/auth.go
+index 942feae..42c4381 100644
+--- a/auth.go
++++ b/auth.go
+@@ -69,7 +69,7 @@ func login(ctx context.Context, retryWithApiKey bool) error {
+ 	}
+ 
+ 	var preLogin preLoginResponse
+-	if err := jsonPOST(ctx, apiURL+"/accounts/prelogin", &preLogin, preLoginRequest{
++	if err := jsonPOST(ctx, idtURL+"/accounts/prelogin", &preLogin, preLoginRequest{
+ 		Email: email,
+ 	}); err != nil {
+ 		return fmt.Errorf("could not pre-login: %v", err)
