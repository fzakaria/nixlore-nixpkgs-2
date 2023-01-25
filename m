From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-completions: avoid collision with trashy
Date: Wed, 25 Jan 2023 02:57:27 +0000
Message-ID: <212522.patch.90ea33995b98@nixpkgs.nixlore.dev>
In-Reply-To: <212522@nixpkgs.nixlore.dev>
References: <212522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212522/commits/90ea33995b982e9be32a0327270344d8acbee80f
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-completions/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/shells/zsh/zsh-completions/default.nix b/pkgs/shells/zsh/zsh-completions/default.nix
index a108473d373c..07c349f9d1c6 100644
--- a/pkgs/shells/zsh/zsh-completions/default.nix
+++ b/pkgs/shells/zsh/zsh-completions/default.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation rec {
 
     # tmuxp install it so avoid collision
     rm $out/share/zsh/site-functions/_tmuxp
+
+    # trashy install it so avoid collision
+    rm $out/share/zsh/site-functions/_trash
   '';
 
   meta = {
