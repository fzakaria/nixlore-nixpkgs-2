From: "Josh Rickmar" <jrick@companyzero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oksh: add shellPath for use as user shells
Date: Tue, 26 Jan 2021 14:28:17 +0000
Message-ID: <110858.patch.6198e24f021e@nixpkgs.nixlore.dev>
In-Reply-To: <110858@nixpkgs.nixlore.dev>
References: <110858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110858/commits/6198e24f021e6601a7e49e734139bd44948a1d14
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the user shell to be set to pkgs.oksh instead of needing
a string like "${pkgs.oksh}/bin/oksh".
---
 pkgs/shells/oksh/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/oksh/default.nix b/pkgs/shells/oksh/default.nix
index 8c2998ab54cc..e0165fb3022f 100644
--- a/pkgs/shells/oksh/default.nix
+++ b/pkgs/shells/oksh/default.nix
@@ -18,4 +18,8 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ siraben ];
     platforms = platforms.all;
   };
+
+  passthru = {
+    shellPath = "/bin/oksh";
+  };
 }
