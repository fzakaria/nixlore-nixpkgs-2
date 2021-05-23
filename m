From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] Add alias kdeApplications
Date: Sun, 23 May 2021 01:50:52 +0000
Message-ID: <124090.patch.9820dd4d7136@nixpkgs.nixlore.dev>
In-Reply-To: <124090@nixpkgs.nixlore.dev>
References: <124090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124090/commits/9820dd4d7136d000675da50719881e0bc1af2ce9
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 06fbe3685051..b2dea3e51aec 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -47,6 +47,9 @@ in (kdeFrameworks // plasma5 // plasma5.thirdParty // kdeGear // qt5 // {
 
   inherit kdeFrameworks plasma5 kdeGear qt5;
 
+  # Alias for backwards compatibility. Added 2021-05-07.
+  kdeApplications = lib.warn "kdeApplications was renamed to kdeGear" kdeGear;
+
   ### LIBRARIES
 
   accounts-qt = callPackage ../development/libraries/accounts-qt { };
