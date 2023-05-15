From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] privacyidea: build on linux only
Date: Mon, 15 May 2023 11:11:39 +0000
Message-ID: <232024.patch.49eee7c7aa6b@nixpkgs.nixlore.dev>
In-Reply-To: <232024@nixpkgs.nixlore.dev>
References: <232024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232024/commits/49eee7c7aa6bafa76d3dd822b9a07981c6175bb5
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not even aware of darwin support, but since it appears to break[1],
I'd say it's skip it.

ZHF #230712

[1] https://hydra.nixos.org/build/219600077
---
 pkgs/applications/misc/privacyidea/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/privacyidea/default.nix b/pkgs/applications/misc/privacyidea/default.nix
index 08497915ad92..3adfe13bd93e 100644
--- a/pkgs/applications/misc/privacyidea/default.nix
+++ b/pkgs/applications/misc/privacyidea/default.nix
@@ -242,5 +242,6 @@ python3'.pkgs.buildPythonPackage rec {
     license = licenses.agpl3Plus;
     homepage = "http://www.privacyidea.org";
     maintainers = with maintainers; [ globin ma27 ];
+    platforms = platforms.linux;
   };
 }
