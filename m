From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchFromGitLab: add meta.changelog
Date: Mon, 01 Nov 2021 16:45:56 +0000
Message-ID: <144141.patch.2dbc01019e5d@nixpkgs.nixlore.dev>
In-Reply-To: <144141@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141/commits/2dbc01019e5d3acb18b716b5caf56b2acbb58d86
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgitlab/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index 9ee0b3ca3686..77e9777e555c 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -23,4 +23,8 @@ let
   }) // passthruAttrs // { inherit name; };
 in
 
-fetcher fetcherArgs // { meta.homepage = "${protocol}://${domain}/${slug}/"; inherit rev; }
+fetcher fetcherArgs // rec {
+  meta.homepage = "${protocol}://${domain}/${slug}";
+  meta.changelog = "${meta.homepage}/-/releases/${rev}/";
+  inherit rev;
+}
