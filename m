From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebar3: 3.20.0 -> 3.21.0
Date: Sun, 21 May 2023 04:34:48 +0000
Message-ID: <233149.patch.afd269a54d54@nixpkgs.nixlore.dev>
In-Reply-To: <233149@nixpkgs.nixlore.dev>
References: <233149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233149/commits/afd269a54d54fd59f0fcea1be5f50e7fbbd78353
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/rebar3/default.nix   |   4 +-
 .../build-managers/rebar3/rebar-deps.nix      | 100 ------------------
 2 files changed, 2 insertions(+), 102 deletions(-)

diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 8a0ff951b9da..6104b7779e84 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -3,7 +3,7 @@
   writeScript, common-updater-scripts, coreutils, git, gnused, nix, rebar3-nix }:
 
 let
-  version = "3.20.0";
+  version = "3.21.0";
   owner = "erlang";
   deps = import ./rebar-deps.nix { inherit fetchFromGitHub fetchgit fetchHex; };
   rebar3 = stdenv.mkDerivation rec {
@@ -16,7 +16,7 @@ let
       inherit owner;
       repo = pname;
       rev = version;
-      sha256 = "1mh5cd3cpnvfv2cwm5bs64ldd2d7iqvikn47v9bpfd76nck3h8nh";
+      sha256 = "QRQlqzYxRD4W63CawXBQ9ysPHzHQ5JrfjPqAivFyJAM=";
     };
 
     buildInputs = [ erlang ];
diff --git a/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix b/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix
index fa4e8b04f8bc..7f6be584098d 100644
--- a/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix
+++ b/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix
@@ -4,106 +4,6 @@ in { builder ? fetchOnly, fetchHex, fetchgit, fetchFromGitHub, overrides ? (x: y
 let
   self = packages // (overrides self packages);
   packages = with self; {
-    ssl_verify_fun = builder {
-      name = "ssl_verify_fun";
-      version = "1.1.6";
-      src = fetchHex {
-        pkg = "ssl_verify_fun";
-        version = "1.1.6";
-        sha256 = "sha256-vbDSRx9FPIj/OQjnaG+G+b4yfQZcwewW+kVAGX6gRoA=";
-      };
-      beamDeps = [ ];
-    };
-    relx = builder {
-      name = "relx";
-      version = "4.7.0";
-      src = fetchHex {
-        pkg = "relx";
-        version = "4.7.0";
-        sha256 = "sha256-oqv6+nC846C5im5RQKyYQpuZgPg1/7RzV/BkVCL8L6M=";
-      };
-      beamDeps = [ bbmustache ];
-    };
-    providers = builder {
-      name = "providers";
-      version = "1.9.0";
-      src = fetchHex {
-        pkg = "providers";
-        version = "1.9.0";
-        sha256 = "sha256-0ofodEBqFQVghkKwo9tbaNato/KrABrsh+f018efwBc=";
-      };
-      beamDeps = [ erlware_commons getopt ];
-    };
-    getopt = builder {
-      name = "getopt";
-      version = "1.0.1";
-      src = fetchHex {
-        pkg = "getopt";
-        version = "1.0.1";
-        sha256 = "sha256-U+Grg7nOtlyWctPno1uAkum9ybPugHIUcaFhwQxZlZw=";
-      };
-      beamDeps = [ ];
-    };
-    eunit_formatters = builder {
-      name = "eunit_formatters";
-      version = "0.5.0";
-      src = fetchHex {
-        pkg = "eunit_formatters";
-        version = "0.5.0";
-        sha256 = "sha256-1si6ITQklE5uBbvAl8MgAc3Qq+OSXQJFTyKbINaHY8k=";
-      };
-      beamDeps = [ ];
-    };
-    erlware_commons = builder {
-      name = "erlware_commons";
-      version = "1.5.0";
-      src = fetchHex {
-        pkg = "erlware_commons";
-        version = "1.5.0";
-        sha256 = "sha256-PnxvsrpMKbDdXf6dAxtmRJ4giOzsGoFGW9n94F7X0Ns=";
-      };
-      beamDeps = [ cf ];
-    };
-    cth_readable = builder {
-      name = "cth_readable";
-      version = "1.5.1";
-      src = fetchHex {
-        pkg = "cth_readable";
-        version = "1.5.1";
-        sha256 = "sha256-aGVBoi7+bKWkGgR7OVFsLdKPs8reXySi8ZFFs5Z/nYA=";
-      };
-      beamDeps = [ cf ];
-    };
-    cf = builder {
-      name = "cf";
-      version = "0.3.1";
-      src = fetchHex {
-        pkg = "cf";
-        version = "0.3.1";
-        sha256 = "sha256-MV6NRH06SwK82/o5etA7u5iKbgqm9E063Q9OPDv5dnI=";
-      };
-      beamDeps = [ ];
-    };
-    certifi = builder {
-      name = "certifi";
-      version = "2.9.0";
-      src = fetchHex {
-        pkg = "certifi";
-        version = "2.9.0";
-        sha256 = "sha256-Jm2ka9sG1sbTX955m8so022YXUJK18CLW7SPW1zdRkE";
-      };
-      beamDeps = [ ];
-    };
-    bbmustache = builder {
-      name = "bbmustache";
-      version = "1.12.2";
-      src = fetchHex {
-        pkg = "bbmustache";
-        version = "1.12.2";
-        sha256 = "sha256-aIszpNXMLVH1da3ws2g/xAo4MUovFQkG7c/Hf1tXezs=";
-      };
-      beamDeps = [ ];
-    };
     meck = builder {
       name = "meck";
       version = "0.8.13";
