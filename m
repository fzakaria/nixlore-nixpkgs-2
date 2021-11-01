From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchFromGitHub: add meta.changelog
Date: Mon, 01 Nov 2021 16:55:37 +0000
Message-ID: <144142.patch.10e597c111fe@nixpkgs.nixlore.dev>
In-Reply-To: <144142@nixpkgs.nixlore.dev>
References: <144142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144142/commits/10e597c111fe899ee1ab7cb1fa0c5e4769e4e428
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchgithub/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index ea95bbb47931..937fe6ec8b12 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -36,4 +36,8 @@ let
   ) // privateAttrs // passthruAttrs // { inherit name; };
 in
 
-fetcher fetcherArgs // { meta.homepage = baseUrl; inherit rev; }
+fetcher fetcherArgs // {
+  meta.homepage = baseUrl;
+  meta.changelog = "${baseUrl}/releases/tag/${rev}";
+  inherit rev;
+}
