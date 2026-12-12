From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: preserve the Darwin code signature
Date: Sat, 12 Dec 2026 22:44:58 +0000
Message-ID: <601567.patch.c978ad61e48a@nixpkgs.nixlore.dev>
In-Reply-To: <601567@nixpkgs.nixlore.dev>
References: <601567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601567/commits/c978ad61e48a0f8c9258fde675860742cbb78e7e
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-6.2-sol)
---
 pkgs/by-name/sp/spotify/darwin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 232908720a79..3aa30f186294 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation {
 
   sourceRoot = ".";
 
+  # Stripping the Spotify executable invalidates its vendor signature.
+  dontStrip = true;
+
   installPhase = ''
     runHook preInstall
 
