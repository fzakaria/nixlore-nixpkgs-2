From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-quickfix: disable checks
Date: Wed, 22 Jun 2022 08:25:04 +0000
Message-ID: <178548.patch.1d7b440340d8@nixpkgs.nixlore.dev>
In-Reply-To: <178548@nixpkgs.nixlore.dev>
References: <178548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178548/commits/1d7b440340d86f6dc8283e063ea03e552bb87242
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests require a Git repository in cwd which is never going to be true for Nix
---
 .../version-management/git-and-tools/git-quickfix/default.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/git-quickfix/default.nix b/pkgs/applications/version-management/git-and-tools/git-quickfix/default.nix
index eefe66550bf6..4b4319f8cd7c 100644
--- a/pkgs/applications/version-management/git-and-tools/git-quickfix/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-quickfix/default.nix
@@ -19,6 +19,8 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256-IAjet/bDG/Hf/whS+yrEQSquj8s5DEmFis+5ysLLuxs=";
   };
 
+  doCheck = false;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [
     Security
