From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icecat-bin: mark as insecure
Date: Tue, 15 Feb 2022 16:13:35 +0000
Message-ID: <160185.patch.4f80d46c5e47@nixpkgs.nixlore.dev>
In-Reply-To: <160185@nixpkgs.nixlore.dev>
References: <160185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160185/commits/4f80d46c5e473417c238f18f7ec7d3cbe481fbb5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was EOL by the time it was introduced into nixpkgs and should have
never gotten merged in the first place.

Browsers are complex beasts, and those that haven't seen an update in
two years simply cannot be secure.
---
 pkgs/applications/networking/browsers/icecat-bin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/icecat-bin/default.nix b/pkgs/applications/networking/browsers/icecat-bin/default.nix
index 2427570a59d0..cdcbd1fcf5e7 100644
--- a/pkgs/applications/networking/browsers/icecat-bin/default.nix
+++ b/pkgs/applications/networking/browsers/icecat-bin/default.nix
@@ -126,5 +126,8 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dan4ik605743 ];
     platforms = platforms.linux;
+    knownVulnerabilities = [
+      "Binary builds of GNU Icecat have not seen an update since 2019, while Firefox has received many security advisories."
+    ];
   };
 }
