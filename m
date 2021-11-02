From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simplify RFC42 settings declarations using circular programs
Date: Tue, 02 Nov 2021 09:23:32 +0000
Message-ID: <144216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144216
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the challenge

Dealing with types and format functions separately is slightly cumbersome.

Not much of a challenge really, but let me present a potential solution using laziness / a technique called "circular programming".

### Status quo

The relevant bits from [the example from Detailed design in RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).
```
let
  settingsFormat = pkgs.formats.json {};
in
{
  options = {
    settings = lib.mkOption {
      type = lib.types.submodule {

        # Declare that the settings option supports arbitrary format values, json here
        freeformType = settingsFormat.type;
      };
    };
  };
  config = {
    environment.etc."foo.json".source =
      # The formats generator function takes a filename and the Nix value
      # representing the format value and produces a filepath with that value
      # rendered in the format
      settingsFormat.generate "foo-config.json" cfg.settings;
  }
}
```
### New situation
```
let
  fooConfig = pkgs.fileFormats.json {
    name = "foo-config.json";
    value = cfg.settings;
  };
in
{
  options = {
    settings = lib.mkOption {
      type = lib.types.submodule {

        # Declare that the settings option supports arbitrary format values, json here
        freeformType = fooConfig.type;
      };
    };
  };
  config = {
    environment.etc."foo.json".source = fooConfig;  # using outPath
  }
}
```
All arguments are specified in one place, which simplifies the api.

This should be possible to implement, thanks to laziness. However, the above formulation does create a dependency from some items in the `options` tree to `pkgs`, which is defined in `config`. This may work, because `pkgs` itself isn't defined through `pkgs.fileFormats`, but perhaps there's something I'm not seeing. An alternative may be as follows:
```
  fooConfig = lib.fileFormats.json {
    inherit pkgs;
    name = "foo-config.json";
    value = cfg.settings;
  };
```
While it is easier to see that this can be implemented without causing too much strictness, it makes `lib` depend on the interface of `pkgs`, which is not desirable.

### Proof of concept

I've tested the idea in a single file; see details below.

Note thate `builtins.seq` was used to simulate depending on a `pkgs` attribute in an option type.
```diff
diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index cea3d51d3ae..8fd026cbf0c 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -4,7 +4,30 @@ let
 
   inherit (lib) literalExpression mkOption types;
 
-  toml = pkgs.formats.toml { };
+  tomlFile = builtins.seq pkgs.formats ({ value, name ? "config.toml" }:
+    let format = pkgs.formats.toml { };
+    in {
+      type = format.type // { description = "TOML value (${name})"; };
+      inherit (format.generate name value) outPath;
+    });
+
+  containersConf = tomlFile {
+    value = cfg.containersConf.settings;
+    name = "containers.conf";
+  };
+
+  storageSettings = tomlFile {
+    value = cfg.storage.settings;
+    name = "storage.conf";
+  };
+
+  registriesSettings = tomlFile {
+    value = {
+      registries = lib.mapAttrs (n: v: { registries = v; }) cfg.registries;
+    };
+    name = "registries.conf";
+  };
+
 in
 {
   meta = {
@@ -43,7 +66,7 @@ in
     };
 
     containersConf.settings = mkOption {
-      type = toml.type;
+      inherit (containersConf) type;
       default = { };
       description = "containers.conf configuration";
     };
@@ -66,7 +89,7 @@ in
     };
 
     storage.settings = mkOption {
-      type = toml.type;
+      inherit (storageSettings) type;
       default = {
         storage = {
           driver = "overlay";
@@ -138,15 +161,11 @@ in
       };
     };
 
-    environment.etc."containers/containers.conf".source =
-      toml.generate "containers.conf" cfg.containersConf.settings;
+    environment.etc."containers/containers.conf".source = containersConf;
 
-    environment.etc."containers/storage.conf".source =
-      toml.generate "storage.conf" cfg.storage.settings;
+    environment.etc."containers/storage.conf".source = storageSettings;
 
-    environment.etc."containers/registries.conf".source = toml.generate "registries.conf" {
-      registries = lib.mapAttrs (n: v: { registries = v; }) cfg.registries;
-    };
+    environment.etc."containers/registries.conf".source = registriesSettings;
 
     environment.etc."containers/policy.json".source =
       if cfg.policy != {} then pkgs.writeText "policy.json" (builtins.toJSON cfg.policy)

```
### Notify maintainers

@roberth @Infinisil

### Metadata

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - formats   # not really affected, but potentially obsolete
  - lib.generators
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144216
