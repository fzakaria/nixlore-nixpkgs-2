From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: preserve the Darwin code signature
Date: Sat, 12 Dec 2026 22:44:58 +0000
Message-ID: <601567.patch.a40e739b8781@nixpkgs.nixlore.dev>
In-Reply-To: <601567@nixpkgs.nixlore.dev>
References: <601567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601567/commits/a40e739b8781d17e4c524a0d126a7980c135ac7a
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212224458.2BUbfMYYucF3L2b-kCxicGYS73ajcJ3_YeTOEe57Clc@z>

Assisted-by: OpenAI Codex (gpt-6.2-sol)
---
 pkgs/by-name/sp/spotify/darwin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 232908720a79..dba3f50fa78b 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation {
 
   sourceRoot = ".";
 
+  dontStrip = true;
+
   installPhase = ''
     runHook preInstall
 
