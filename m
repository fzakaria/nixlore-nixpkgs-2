From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maturin: passthru rustPlatform that is used
Date: Mon, 26 Oct 2020 15:00:28 +0000
Message-ID: <101771.patch.5f55ccf87dc8@nixpkgs.nixlore.dev>
In-Reply-To: <101771@nixpkgs.nixlore.dev>
References: <101771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101771/commits/5f55ccf87dc8f465a13969235aabd5f469b8e5e7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python package python3.pkgs.maturin needs to know the paths to cargo
and rustc.
---
 pkgs/development/tools/rust/maturin/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/rust/maturin/default.nix b/pkgs/development/tools/rust/maturin/default.nix
index 723ea94152ca..c6d1bc2dae9a 100644
--- a/pkgs/development/tools/rust/maturin/default.nix
+++ b/pkgs/development/tools/rust/maturin/default.nix
@@ -25,6 +25,10 @@ in rustPlatform.buildRustPackage rec {
   # Requires network access, fails in sandbox.
   doCheck = false;
 
+  passthru = {
+    inherit rustPlatform;
+  };
+
   meta = with stdenv.lib; {
     description = "Build and publish crates with pyo3 bindings as python packages";
     homepage = "https://github.com/PyO3/maturin";
