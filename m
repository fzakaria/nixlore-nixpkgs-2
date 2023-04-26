From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf: enable pgo
Date: Wed, 26 Apr 2023 17:48:54 +0000
Message-ID: <228363.patch.58d5fd15effe@nixpkgs.nixlore.dev>
In-Reply-To: <228363@nixpkgs.nixlore.dev>
References: <228363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228363/commits/58d5fd15effe829d9fc4cc5f1cc66d12bb961ab9
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Librewolf no longer hangs in the profile phase when pgo is enabled

Fixes #167065
---
 pkgs/applications/networking/browsers/librewolf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index b4068d5acfc2..4dde2d57d7e0 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -29,7 +29,6 @@ in
 }).override {
   crashreporterSupport = false;
   enableOfficialBranding = false;
-  pgoSupport = false; # Profiling gets stuck and doesn't terminate.
 }).overrideAttrs (prev: {
   MOZ_REQUIRE_SIGNING = "";
 })
