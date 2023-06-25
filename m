From: "leonardohn" <leonardohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: DeepFilterNet (LADSPA plugin)
Date: Sun, 25 Jun 2023 19:14:11 +0000
Message-ID: <236646.c1606224120@nixpkgs.nixlore.dev>
In-Reply-To: <236646@nixpkgs.nixlore.dev>
References: <236646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236646#issuecomment-1606224120
X-GitHub-Login: leonardohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented the package and the module, but I'm still having problems to get it to work as expected.

Package
```nix
{
  lib,
  pkgs,
  fetchurl,
  fetchFromGitHub,
  rustPlatform,
}:
with lib;
  rustPlatform.buildRustPackage rec {
    pname = "deep-filter-ladspa";
    version = "0.5.0";

    src = fetchFromGitHub {
      owner = "Rikorose";
      repo = "DeepFilterNet";
      rev = "a76dbcb540e177ba94dd560809fd6af496b18913";
      sha256 = "sha256-q+SB6lxDd7V+UJW5WCGu0xfDIq4IFUQR6l4R4/lozmE=";
    };

    cargoLock = let
      baseUrl = "https://raw.githubusercontent.com/Rikorose/DeepFilterNet";
      sha256 = "sha256-vf5l44eg7QFEdrnqSjgvaf/iiXeBjbK4SceAaMGltyk=";
      url = "${baseUrl}/${src.rev}/Cargo.lock";
    in {
      lockFile = fetchurl {inherit url sha256;};
      outputHashes = {
        "hdf5-0.8.1" = "sha256-TQaIgu2ww/2HTaJC7q/lLWjTdSwIJ2G2RvO0WS5mfcM=";
      };
    };

    buildAndTestSubdir = "ladspa";
    postInstall = ''
      mv $out/lib $out/ladspa
      mkdir $out/lib
      mv $out/ladspa $out/lib
    '';

    nativeBuildInputs = with pkgs; [alsa-lib cmake pkg-config python3];
    patches = [./patches/remove-nightly-req.patch];

    meta = {
      description = "DeepFilterNet LADSPA Plugin";
      platform = platforms.all;
      license = licenses.mit;
    };
  }
```
Module
```nix
{
  config,
  lib,
  pkgs,
  ...
}:
with lib; let
  cfg = config.services.deep-filter-ladspa;
  pkg = pkgs.deep-filter-ladspa;
  conf-prefix = "pipewire/pipewire.conf.d";
  sink-file = "deep-filter-stereo-sink.conf";
  source-file = "deep-filter-mono-source.conf";
in {
  options.services.deep-filter-ladspa = {
    enable = mkEnableOption (mdDoc "deep-filter-ladspa");

    sink = {
      enable = mkEnableOption (mdDoc ''
        Enables the DeepFilter Stereo Sink.
      '');

      attenuation = mkOption {
        description = mdDoc ''
          Defines the attenuation limit (in dB).
        '';
        type = types.float;
        default = 100.0;
      };
    };

    source = {
      enable = mkEnableOption (mdDoc ''
        Enables the DeepFilter Mono Source.
      '');

      attenuation = mkOption {
        description = mdDoc ''
          Defines the attenuation limit (in dB).
        '';
        type = types.float;
        default = 100.0;
      };
    };
  };

  config = mkIf cfg.enable {
    environment.systemPackages = [pkg];
    environment.etc."${conf-prefix}/${sink-file}" = mkIf cfg.sink.enable {
      source = (pkgs.formats.json {}).generate sink-file {
        "context.modules" = [
          {
            "name" = "libpipewire-module-filter-chain";
            "args" = {
              "node.description" = "DeepFilter Noise Cancelling Sink";
              "media.name" = "DeepFilter Noise Cancelling Sink";
              "filter.graph" = {
                "nodes" = [
                  {
                    "type" = "ladspa";
                    "name" = "DeepFilter Stereo";
                    "plugin" = "${pkg}/lib/ladspa/libdeep_filter_ladspa.so";
                    "label" = "deep_filter_stereo";
                    "control" = {
                      "Attenuation Limit (dB)" = cfg.sink.attenuation;
                    };
                  }
                ];
              };
              "audio.rate" = 48000;
              "capture.props" = {
                "node.name" = "deep_filter_stereo_output";
                "node.passive" = true;
              };
              "playback.props" = {
                "node.name" = "deep_filter_stereo_input";
                "media.class" = "Audio/Sink";
              };
            };
          }
        ];
      };
    };

    environment.etc."${conf-prefix}/${source-file}" = mkIf cfg.source.enable {
      source = (pkgs.formats.json {}).generate source-file {
        "context.modules" = [
          {
            "name" = "libpipewire-module-filter-chain";
            "args" = {
              "node.description" = "DeepFilter Noise Cancelling Source";
              "media.name" = "DeepFilter Noise Cancelling Source";
              "filter.graph" = {
                "nodes" = [
                  {
                    "type" = "ladspa";
                    "name" = "DeepFilter Mono";
                    "plugin" = "${pkg}/lib/ladspa/libdeep_filter_ladspa.so";
                    "label" = "deep_filter_mono";
                    "control" = {
                      "Attenuation Limit (dB)" = cfg.source.attenuation;
                    };
                  }
                ];
              };
              "audio.rate" = 48000;
              "capture.props" = {
                "node.name" = "deep_filter_mono_input";
                "node.passive" = true;
              };
              "playback.props" = {
                "node.name" = "deep_filter_mono_output";
                "media.class" = "Audio/Source";
              };
            };
          }
        ];
      };
    };
  };
}
```
Patch
```diff
--- a/libDF/src/lib.rs
+++ b/libDF/src/lib.rs
@@ -1,5 +1,4 @@
 #![allow(dead_code)]
-#![cfg_attr(feature = "tract", feature(get_mut_unchecked))]

 use std::ops::MulAssign;
 use std::sync::Arc;
diff --git a/libDF/src/tract.rs b/libDF/src/tract.rs
index b358443..5f20c57 100644
--- a/libDF/src/tract.rs
+++ b/libDF/src/tract.rs
@@ -957,10 +957,8 @@ pub fn as_array_mut_complex<'a>(
     }
 }
 pub fn tvalue_as_mut(x: &mut TValue) -> &mut Tensor {
-    unsafe {
-        match x {
-            TValue::Var(x) => Rc::get_mut_unchecked(x),
-            TValue::Const(x) => Arc::get_mut_unchecked(x),
-        }
+    match x {
+        TValue::Var(x) => Rc::get_mut(x).unwrap(),
+        TValue::Const(x) => Arc::get_mut(x).unwrap(),
     }
 }
```
EDIT: The patch is required so we don't need Rust nightly support.
