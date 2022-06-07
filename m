From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Update nixos/modules/services/continuous-integration/github-runners.nix
Date: Tue, 07 Jun 2022 10:17:41 +0000
Message-ID: <176691.patch.69d9538b345e@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691/commits/69d9538b345e48a74c2ed3b279f8cb4a73a8261f
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Haupert <mail@vincent-haupert.de>
---
 .../modules/services/continuous-integration/github-runners.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/github-runners.nix b/nixos/modules/services/continuous-integration/github-runners.nix
index 693dc17076ff..7160e1cbc156 100644
--- a/nixos/modules/services/continuous-integration/github-runners.nix
+++ b/nixos/modules/services/continuous-integration/github-runners.nix
@@ -44,7 +44,7 @@ in
         (import ./github-runner/service.nix (args // {
           inherit svcName;
           cfg = v;
-          systemdDir = svcName;
+          systemdDir = "github-runner/${n}";
         }))
     );
   };
