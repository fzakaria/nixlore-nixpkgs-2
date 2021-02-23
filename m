From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nomad_0_11: mark as insecure
Date: Tue, 23 Feb 2021 21:49:23 +0000
Message-ID: <114177.patch.88c30968edb5@nixpkgs.nixlore.dev>
In-Reply-To: <114177@nixpkgs.nixlore.dev>
References: <114177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114177/commits/88c30968edb598cf7cb10f03e8d64c3cbcf3eea5
X-GitHub-Login: dotlambda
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
