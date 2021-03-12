From: "Louis Blin" <45168934+lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools.streamLayeredImage: expose conf / streamScript in passthru
Date: Fri, 12 Mar 2021 23:50:41 +0000
Message-ID: <116119.patch.0e21faba410a@nixpkgs.nixlore.dev>
In-Reply-To: <116119@nixpkgs.nixlore.dev>
References: <116119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116119/commits/0e21faba410a990d6ce8cdb0e52eab5ce9cb0807
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful to create wrappers around `streamLayeredImage` and tweak
`conf` after it has been generated.

Specifically, we want to update the image tag (`repo_tag` in `conf`)
with a unique suffix based on the short hash of the
`streamLayeredImage` derivation.
---
 pkgs/build-support/docker/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index fec289f0ff1e..26788b816029 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -860,6 +860,7 @@ rec {
         inherit (conf) imageName;
         passthru = {
           inherit (conf) imageTag;
+          inherit conf streamScript;
 
           # Distinguish tarballs and exes at the Nix level so functions that
           # take images can know in advance how the image is supposed to be used.
