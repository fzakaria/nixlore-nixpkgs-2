From: "Rahul Rameshbabu" <robotrahul123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia-x11: stable marked broken with kernel >= 5.11
Date: Wed, 28 Apr 2021 04:06:03 +0000
Message-ID: <120972.patch.c87fa5eb1933@nixpkgs.nixlore.dev>
In-Reply-To: <120972@nixpkgs.nixlore.dev>
References: <120972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120972/commits/c87fa5eb19337d6dbcc551bf410971ee6da2d656
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index eed8d6ea30d6..ff00803cfafb 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -26,6 +26,8 @@ rec {
       sha256_64bit = "6tyMfggvZVQPp/aiSdgwn7VG/mIGb0lUcnAdyMEDoVM=";
       settingsSha256 = "70ABqnO/heCp/5IztpU0Lo7eZd4n4wUoTlp1xIQ3aCc=";
       persistencedSha256 = "36sM+djZvm77Gle7dcZ5tppgzQkD4IA0FJgCGsdZRI8=";
+
+      broken = with kernel; kernelAtLeast "5.11";
     }
     else legacy_390;
 
