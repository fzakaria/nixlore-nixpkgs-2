From: "Tako Marks" <me@github.tako.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/kanidm: Bind mount cacert path in unixd service
Date: Thu, 15 Sep 2022 18:35:29 +0000
Message-ID: <191368.patch.e34c4f85cb1e@nixpkgs.nixlore.dev>
In-Reply-To: <191368@nixpkgs.nixlore.dev>
References: <191368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191368/commits/e34c4f85cb1e901bebde4de1d42c7f98753040d4
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to be able to use the unixd service with the `verify_ca` and
`verify_hostnames` set to `true` it needs to be able to read the
certificate store. This change bind mounts the cacert paths for the
unixd service.

(cherry picked from commit 3df41451e3f5179e1d02cf8366f1646ff3eb94ae)
---
 nixos/modules/services/security/kanidm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index a7c51b9a877f..6d3002166b37 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -248,6 +248,8 @@ in
           "-/etc/localtime"
           "-/etc/kanidm"
           "-/etc/static/kanidm"
+          "-/etc/ssl"
+          "-/etc/static/ssl"
         ];
         BindPaths = [
           # To create the socket
