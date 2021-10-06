From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare: mark as vulnerable to CVE-2021-41867, CVE-2021-41868
Date: Wed, 06 Oct 2021 17:36:44 +0000
Message-ID: <140785.patch.751c22c7f593@nixpkgs.nixlore.dev>
In-Reply-To: <140785@nixpkgs.nixlore.dev>
References: <140785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140785/commits/751c22c7f5937903638b7bfae04fe30437c13c92
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bumping to a fixed version would require bumping tor, and patching
doesn't appear simple.
---
 pkgs/applications/networking/onionshare/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index 124ee9a20ead..91f8cdcd1cc2 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -52,6 +52,8 @@ let
 
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ lourkeur ];
+
+    knownVulnerabilities = [ "CVE-2021-41867" "CVE-2021-41868" ];
   };
 
 in rec {
