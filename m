From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] firefox, firefox-bin: fetch GPG key from keyring
Date: Sat, 19 Jun 2021 05:12:52 +0000
Message-ID: <127439.patch.080dd8ae3e58@nixpkgs.nixlore.dev>
In-Reply-To: <127439@nixpkgs.nixlore.dev>
References: <127439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127439/commits/080dd8ae3e588ff87c952a24d4aa3ae866494a03
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1415289e67cf4a8e0ffd81088d549fbafc93e782)
---
 pkgs/applications/networking/browsers/firefox-bin/update.nix | 3 ++-
 pkgs/applications/networking/browsers/firefox/update.nix     | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
index 03815a703321..fc39f34f3dd9 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/update.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/update.nix
@@ -24,7 +24,8 @@ in writeScript "update-${name}" ''
   pushd ${basePath}
 
   export GNUPGHOME=`mktemp -d`
-  gpg --keyserver hkps://gpg.mozilla.org --recv-keys 14F26682D0916CDD81E37B6D61B7B526D98F0353
+
+  gpg --receive-keys 61B7B526D98F0353
 
   tmpfile=`mktemp`
   url=${baseUrl}
diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
index b297e9727b0d..5bcfe3c84770 100644
--- a/pkgs/applications/networking/browsers/firefox/update.nix
+++ b/pkgs/applications/networking/browsers/firefox/update.nix
@@ -21,7 +21,7 @@ writeScript "update-${attrPath}" ''
   set -eux
   HOME=`mktemp -d`
   export GNUPGHOME=`mktemp -d`
-  gpg --import ${../firefox-bin/mozilla.asc}
+  gpg --receive-keys 61B7B526D98F0353
 
   url=${baseUrl}
 
