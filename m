From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/48] zeroc-ice: skip failing test
Date: Mon, 01 Aug 2022 08:53:39 +0000
Message-ID: <184513.patch.508b95a49cd1@nixpkgs.nixlore.dev>
In-Reply-To: <184513@nixpkgs.nixlore.dev>
References: <184513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184513/commits/508b95a49cd10310bb4b2ec8454d79298476136c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62cc9ad726efc582384b533b6d1aebba113114cf)
It's expired test certificate(s).
---
 pkgs/development/libraries/zeroc-ice/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/zeroc-ice/default.nix b/pkgs/development/libraries/zeroc-ice/default.nix
index b60168a6f5cb..4eef03c4a619 100644
--- a/pkgs/development/libraries/zeroc-ice/default.nix
+++ b/pkgs/development/libraries/zeroc-ice/default.nix
@@ -54,6 +54,9 @@ in stdenv.mkDerivation rec {
     # these tests require network access so we need to skip them.
     brokenTests = map escapeRegex [
       "Ice/udp" "Glacier2" "IceGrid/simple" "IceStorm" "IceDiscovery/simple"
+
+      # FIXME: certificate expired, remove for next release?
+      "IceSSL/configuration"
     ];
     # matches CONFIGS flag in makeFlagsArray
     configFlag = optionalString cpp11 "--config=cpp11-shared";
