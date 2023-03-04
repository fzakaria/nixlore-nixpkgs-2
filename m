From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _5etools: Disable hydra builds
Date: Sat, 04 Mar 2023 19:45:07 +0000
Message-ID: <219557.patch.419ff35b403a@nixpkgs.nixlore.dev>
In-Reply-To: <219557@nixpkgs.nixlore.dev>
References: <219557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219557/commits/419ff35b403af0340d5a14fa03ab364817370b08
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source tarball is too large for hydras output limit.

https://hydra.nixos.org/build/210505879
---
 pkgs/servers/web-apps/5etools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/5etools/default.nix b/pkgs/servers/web-apps/5etools/default.nix
index 03335be5ae84..856384aa173f 100644
--- a/pkgs/servers/web-apps/5etools/default.nix
+++ b/pkgs/servers/web-apps/5etools/default.nix
@@ -15,5 +15,6 @@ fetchFromGitHub rec {
     changelog = "https://github.com/5etools-mirror-1/5etools-mirror-1.github.io/releases/tag/v${version}";
     license = [ licenses.mit ];
     maintainers = with maintainers; [ urandom ];
+    hydraPlatforms = []; # src tarball is 4.7G, unpackeed 4.8G, exceeds hydras output limit
   };
 }
