From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/starship: Allow using presets
Date: Sat, 14 Jan 2023 18:58:22 +0000
Message-ID: <210745.patch.208e4cdcca30@nixpkgs.nixlore.dev>
In-Reply-To: <210745@nixpkgs.nixlore.dev>
References: <210745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210745/commits/208e4cdcca30bd079ca381b3ba2fbde528402cbc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until there is a native method, we need to merge it manually.
https://www.github.com/starship/starship/issues/3039
---
 nixos/modules/programs/starship.nix | 42 ++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
index b56c0b256164..888d19377290 100644
--- a/nixos/modules/programs/starship.nix
+++ b/nixos/modules/programs/starship.nix
@@ -7,12 +7,52 @@ let
 
   settingsFormat = pkgs.formats.toml { };
 
-  settingsFile = settingsFormat.generate "starship.toml" cfg.settings;
+  settingsFileNixos = settingsFormat.generate "starship.toml" cfg.settings;
+
+  settingsFileMerged = pkgs.runPythonScriptWith {
+    name = "starship.toml";
+    python = pkgs.python3.withPackages (pp: [
+      pp.jsonmerge
+      pp.toml
+    ]);
+  } ''
+    from jsonmerge import merge
+    import os
+    import subprocess
+    import toml
+    import tempfile
+
+    with tempfile.TemporaryDirectory() as tmpdir:
+        preset = subprocess.check_output(
+            ["${pkgs.starship}/bin/starship", "preset", "${cfg.preset}"],
+            env={
+                "HOME": tmpdir,
+            },
+            encoding="utf-8",
+        )
+    preset = toml.loads(preset)
+    with open("${settingsFileNixos}") as settings_file:
+        settings = toml.load(settings_file)
+    merged = merge(preset, settings)
+    with open(os.environ["out"], "w") as out:
+        toml.dump(merged, out)
+  '';
+
+  settingsFile = if cfg.preset != null then settingsFileMerged else settingsFileNixos;
 
 in {
   options.programs.starship = {
     enable = mkEnableOption (lib.mdDoc "the Starship shell prompt");
 
+    preset = mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "pure-preset";
+      description = lib.mdDoc ''
+        A [configuration preset](https://starship.rs/presets/) to merge settings into.
+      '';
+    };
+
     settings = mkOption {
       inherit (settingsFormat) type;
       default = { };
