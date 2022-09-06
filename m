From: "Tako Marks" <me@github.tako.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kanidm: Bind mount cacert path in unixd service
Date: Tue, 06 Sep 2022 08:29:06 +0000
Message-ID: <189975.patch.3df41451e3f5@nixpkgs.nixlore.dev>
In-Reply-To: <189975@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975/commits/3df41451e3f5179e1d02cf8366f1646ff3eb94ae
X-GitHub-Login: Tasqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to be able to use the unixd service with the `verify_ca` and
`verify_hostnames` set to `true` it needs to be able to read the
certificate store. This change bind mounts the cacert paths for the
unixd service.
---
 nixos/modules/services/security/kanidm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 53929761b86c..788e06ffecf0 100644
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
