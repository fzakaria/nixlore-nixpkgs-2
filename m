From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: mark as insecure
Date: Tue, 26 Jan 2021 12:33:20 +0000
Message-ID: <110848.patch.46e031ddd6cc@nixpkgs.nixlore.dev>
In-Reply-To: <110848@nixpkgs.nixlore.dev>
References: <110848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110848/commits/46e031ddd6cc1b484c014e5553cb57e5cc5abfd8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package from nixos-unstable should be used instead.
---
 pkgs/servers/home-assistant/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 17ce095e3938..4350fde48762 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -144,5 +144,9 @@ in with py.pkgs; buildPythonApplication rec {
     description = "Open-source home automation platform running on Python 3";
     license = licenses.asl20;
     maintainers = with maintainers; [ dotlambda globin mic92 hexa ];
+    knownVulnerabilities = [
+      "https://www.home-assistant.io/blog/2021/01/22/security-disclosure/"
+      "https://www.home-assistant.io/blog/2021/01/23/security-disclosure2/"
+    ];
   };
 }
