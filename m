From: "Jonas Meurer" <jmpunkt@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmon: fix checkPhase
Date: Sat, 03 Oct 2020 14:27:37 +0000
Message-ID: <99482.patch.a56f46e6e300@nixpkgs.nixlore.dev>
In-Reply-To: <99482@nixpkgs.nixlore.dev>
References: <99482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99482/commits/a56f46e6e3006f575c2158160c0da5c7d1b05dab
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kmon contains tests which parse the given arguments. The argument
parser used in the test is the actual argument parser used by the Kmon
binary. By default Nix provides the `--test-threads` argument. This
argument can not be parsed by the Kmon parser, thus the test fails.
---
 pkgs/tools/system/kmon/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/system/kmon/default.nix b/pkgs/tools/system/kmon/default.nix
index a2610327f618..f42fdda50c6e 100644
--- a/pkgs/tools/system/kmon/default.nix
+++ b/pkgs/tools/system/kmon/default.nix
@@ -21,6 +21,10 @@ rustPlatform.buildRustPackage rec {
     install -D man/kmon.8 -t $out/share/man/man8/
   '';
 
+  # NOTICE: tests will parse provided arguments, thus do not provide
+  # any arguments
+  checkPhase = "cargo test";
+
   meta = with stdenv.lib; {
     description = "Linux Kernel Manager and Activity Monitor";
     homepage = "https://github.com/orhun/kmon";
