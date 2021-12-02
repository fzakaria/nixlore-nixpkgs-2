From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nss_3_53: mark vulnerable to CVE-2021-43527
Date: Thu, 02 Dec 2021 00:19:08 +0000
Message-ID: <148225.patch.bb4549215a8a@nixpkgs.nixlore.dev>
In-Reply-To: <148225@nixpkgs.nixlore.dev>
References: <148225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148225/commits/bb4549215a8aafd1a25c97a3f450e04886bdc1b6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/3.53.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/nss/3.53.nix b/pkgs/development/libraries/nss/3.53.nix
index 9f281743f6cf..21ff38fbc09b 100644
--- a/pkgs/development/libraries/nss/3.53.nix
+++ b/pkgs/development/libraries/nss/3.53.nix
@@ -165,5 +165,8 @@ in stdenv.mkDerivation rec {
     description = "A set of libraries for development of security-enabled client and server applications";
     license = licenses.mpl20;
     platforms = platforms.all;
+    knownVulnerabilities = [
+      "https://www.mozilla.org/en-US/security/advisories/mfsa2021-51/#CVE-2021-43527"
+    ];
   };
 }
