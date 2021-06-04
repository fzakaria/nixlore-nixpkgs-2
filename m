From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mautrix-signal: allow later mautrix releases
Date: Fri, 04 Jun 2021 22:31:54 +0000
Message-ID: <125742.patch.f20b6f86bd5d@nixpkgs.nixlore.dev>
In-Reply-To: <125742@nixpkgs.nixlore.dev>
References: <125742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125742/commits/f20b6f86bd5d53dee3715e04bc50bc5a2e0948a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-signal/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
index c39394879fb4..a0cb4849cdb9 100644
--- a/pkgs/servers/mautrix-signal/default.nix
+++ b/pkgs/servers/mautrix-signal/default.nix
@@ -29,6 +29,11 @@ python3Packages.buildPythonPackage rec {
     yarl
   ];
 
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace "mautrix>=0.8.14,<0.9" "mautrix>=0.9,<0.10"
+  '';
+
   doCheck = false;
 
   postInstall = ''
