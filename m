From: "Colin Summers" <me@colinxsummers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove preamble from write*Text
Date: Wed, 19 May 2021 01:55:32 +0000
Message-ID: <123608.patch.2a4612165b71@nixpkgs.nixlore.dev>
In-Reply-To: <123608@nixpkgs.nixlore.dev>
References: <123608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123608/commits/2a4612165b7125502834a2a523e8170b05b3d827
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 4fac048384f7..494f8942f260 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -243,7 +243,6 @@ rec {
       inherit name;
       inherit (runtime) checkPhase;
       text = ''
-        ${runtime.preamble}
         ${text}
         '';
     };
@@ -264,7 +263,6 @@ rec {
       inherit name;
       inherit (bash) checkPhase;
       text = ''
-        ${bash.preamble}
         ${text}
         '';
     };
@@ -285,7 +283,6 @@ rec {
       inherit name;
       inherit (zsh) checkPhase;
       text = ''
-        ${zsh.preamble}
         ${text}
         '';
     };
@@ -306,7 +303,6 @@ rec {
       inherit name;
       inherit (dash) checkPhase;
       text = ''
-        ${dash.preamble}
         ${text}
         '';
     };
