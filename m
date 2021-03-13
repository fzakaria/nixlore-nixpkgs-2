From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] nomad_0_11: mark as insecure
Date: Sat, 13 Mar 2021 09:17:30 +0000
Message-ID: <116157.patch.88c30968edb5@nixpkgs.nixlore.dev>
In-Reply-To: <116157@nixpkgs.nixlore.dev>
References: <116157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116157/commits/88c30968edb598cf7cb10f03e8d64c3cbcf3eea5
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2021-3283 was fixed in 0.12.10 and 1.0.3.
---
 pkgs/applications/networking/cluster/nomad/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/nomad/generic.nix b/pkgs/applications/networking/cluster/nomad/generic.nix
index 0bfdb0b27f6e..f12c98b344d8 100644
--- a/pkgs/applications/networking/cluster/nomad/generic.nix
+++ b/pkgs/applications/networking/cluster/nomad/generic.nix
@@ -36,5 +36,6 @@ buildGoPackage rec {
     platforms = platforms.unix;
     license = licenses.mpl20;
     maintainers = with maintainers; [ rushmorem pradeepchhetri endocrimes ];
+    knownVulnerabilities = optional (versionOlder version "0.12.10") "CVE-2021-3283";
   };
 }
