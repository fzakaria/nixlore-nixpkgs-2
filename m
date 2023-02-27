From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jira_cli: mark as broken
Date: Mon, 27 Feb 2023 13:30:09 +0000
Message-ID: <218613.patch.6c4c6f731252@nixpkgs.nixlore.dev>
In-Reply-To: <218613@nixpkgs.nixlore.dev>
References: <218613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218613/commits/6c4c6f731252e4530d1c0ca900bb445251b8dc3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jira_cli/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/jira_cli/default.nix b/pkgs/development/tools/jira_cli/default.nix
index d8a639ec5b96..3a3b82e79e90 100644
--- a/pkgs/development/tools/jira_cli/default.nix
+++ b/pkgs/development/tools/jira_cli/default.nix
@@ -28,5 +28,10 @@ in
       homepage = "https://github.com/alisaifee/jira-cli";
       maintainers = with maintainers; [ nyarly ];
       license = licenses.mit;
+      # Project is unmaintained
+      # https://github.com/alisaifee/jira-cli#this-project-needs-a-new-owner
+      # Requires suds-jurko which was removed (due to the usage of use_2to3)
+      # Checked on 2023-02-27
+      broken = true;
     };
   }
