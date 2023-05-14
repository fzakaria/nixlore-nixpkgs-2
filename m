From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanomq: add CVE-2023-29994, CVE-2023-29995, CVE-2023-29996 & more to knownVulnerabilities
Date: Sun, 14 May 2023 21:11:46 +0000
Message-ID: <231917.patch.c4783764439b@nixpkgs.nixlore.dev>
In-Reply-To: <231917@nixpkgs.nixlore.dev>
References: <231917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231917/commits/c4783764439b34000deaae599b808756a69f6015
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mqtt/nanomq/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/mqtt/nanomq/default.nix b/pkgs/servers/mqtt/nanomq/default.nix
index 3d0cbcb37e6b..791f816fb5dc 100644
--- a/pkgs/servers/mqtt/nanomq/default.nix
+++ b/pkgs/servers/mqtt/nanomq/default.nix
@@ -32,5 +32,11 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ sikmir ];
     platforms = platforms.unix;
+    knownVulnerabilities = [
+      "CVE-2023-29994"
+      "CVE-2023-29995"
+      "CVE-2023-29996"
+      "https://github.com/emqx/nanomq/issues/1050"  # not individually assigned CVEs
+    ];
   };
 }
