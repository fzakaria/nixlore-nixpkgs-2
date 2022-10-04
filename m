From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vouch-proxy: enable checkPhase
Date: Tue, 04 Oct 2022 05:35:47 +0000
Message-ID: <194349.patch.d7c3c2a029bc@nixpkgs.nixlore.dev>
In-Reply-To: <194349@nixpkgs.nixlore.dev>
References: <194349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194349/commits/d7c3c2a029bc92d21887d054651f6a8817c1b738
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fixed tests in https://github.com/vouch/vouch-proxy/commit/8eae4e5edc9
---
 pkgs/servers/vouch-proxy/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/servers/vouch-proxy/default.nix b/pkgs/servers/vouch-proxy/default.nix
index b812454fc4c5..9ef0e17f9570 100644
--- a/pkgs/servers/vouch-proxy/default.nix
+++ b/pkgs/servers/vouch-proxy/default.nix
@@ -18,9 +18,6 @@ buildGoModule rec {
     "-X main.version=${version}"
   ];
 
-  # broken with go>1.16
-  doCheck = false;
-
   preCheck = ''
     export VOUCH_ROOT=$PWD
   '';
