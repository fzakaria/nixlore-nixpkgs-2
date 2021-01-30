From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: mark as insecure
Date: Sat, 30 Jan 2021 11:17:19 +0000
Message-ID: <111291.patch.859c808854f4@nixpkgs.nixlore.dev>
In-Reply-To: <111291@nixpkgs.nixlore.dev>
References: <111291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111291/commits/859c808854f46bc6c34a0f4f7cf2a84506bbe8e5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a03847e69695607b15956e09b3ab2f9c2425383b)
---
 pkgs/servers/limesurvey/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/limesurvey/default.nix b/pkgs/servers/limesurvey/default.nix
index 023e1bbd2ccf..2e3289092a50 100644
--- a/pkgs/servers/limesurvey/default.nix
+++ b/pkgs/servers/limesurvey/default.nix
@@ -37,5 +37,10 @@ stdenv.mkDerivation rec {
     homepage = "https://www.limesurvey.org";
     maintainers = with maintainers; [offline];
     platforms = with platforms; unix;
+    knownVulnerabilities = [
+      # https://github.com/LimeSurvey/LimeSurvey/blob/3.x-LTS/docs/release_notes.txt
+      "Unauthorized access to statistics of a survey with certain permission configurations"
+      "Persistent XSS in browse response"
+    ];
   };
 }
