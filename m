From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] firefox.updateScript: Convert hexadecimal SHA-512 hashes to SRI format
Date: Sat, 16 Sep 2023 18:36:10 +0000
Message-ID: <255518.patch.360adf5509f1@nixpkgs.nixlore.dev>
In-Reply-To: <255518@nixpkgs.nixlore.dev>
References: <255518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255518/commits/360adf5509f1f9b6f3a3e0fb1d044a693bbf20da
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/update.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
index 46e3a5cb4a95..6f1a344312e1 100644
--- a/pkgs/applications/networking/browsers/firefox/update.nix
+++ b/pkgs/applications/networking/browsers/firefox/update.nix
@@ -43,6 +43,7 @@ writeScript "update-${attrPath}" ''
   gpgv --keyring="$GNUPGHOME"/pubring.kbx "$HOME"/shasums.asc "$HOME"/shasums
 
   hash=$(grep '\.source\.tar\.xz$' "$HOME"/shasums | grep '^[^ ]*' -o)
+  sriHash=$(nix-hash --type sha512 --to-sri "$hash")
 
   update-source-version ${attrPath} "$version" "$hash" "" --version-key=${versionKey}
 ''
