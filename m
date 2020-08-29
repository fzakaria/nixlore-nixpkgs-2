From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib: allow to import JSON and TOML files
Date: Sat, 29 Aug 2020 20:51:14 +0000
Message-ID: <96641.patch.035627dff23c@nixpkgs.nixlore.dev>
In-Reply-To: <96641@nixpkgs.nixlore.dev>
References: <96641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96641/commits/035627dff23c4524345c4013e5e01ca95597452b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vision here is that configuration tools can generate .json or .toml
files, which can be plugged into an existing configuration.

Eg:

    { lib, ... }:
    {
      imports = [
        (lib.modules.importJSON ./hardware-configuration.json)
      ];
    }
---
 lib/modules.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 412c7f1df712..e7012742a982 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -869,4 +869,21 @@ rec {
       ];
     };
 
+  /* Use this function to import a JSON file as NixOS configuration.
+
+     importJSON -> path -> attrs
+  */
+  importJSON = file: {
+    _file = file;
+    config = lib.importJSON file;
+  };
+
+  /* Use this function to import a TOML file as NixOS configuration.
+
+     importTOML -> path -> attrs
+  */
+  importTOML = file: {
+    _file = file;
+    config = lib.importTOML file;
+  };
 }
