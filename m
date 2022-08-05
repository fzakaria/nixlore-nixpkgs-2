From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mautrix-facebook: set verification levels
Date: Fri, 05 Aug 2022 17:08:24 +0000
Message-ID: <185280.patch.6a270bd214e1@nixpkgs.nixlore.dev>
In-Reply-To: <185280@nixpkgs.nixlore.dev>
References: <185280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185280/commits/6a270bd214e1e935f21e939353c9adcbde648fe7
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are now required otherwise startup fails with:

> TypeError: 'NoneType' object is not subscriptable

The chosen levels are stricter than default but don't require unsupported signing or DB editing so seem like a reasonable high bar for now. It is easy for users to lower the levels so it is better to be stricter by default.

Default levels: https://github.com/mautrix/facebook/blob/0ce0588725f86719b3c83cd6f08dc18d06276938/mautrix_facebook/example-config.yaml#L247-L263
---
 nixos/modules/services/matrix/mautrix-facebook.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/matrix/mautrix-facebook.nix b/nixos/modules/services/matrix/mautrix-facebook.nix
index 6094e0e7413b..8153c9d7c0bc 100644
--- a/nixos/modules/services/matrix/mautrix-facebook.nix
+++ b/nixos/modules/services/matrix/mautrix-facebook.nix
@@ -44,6 +44,12 @@ in {
             encryption = {
               allow = true;
               default = true;
+
+              verification_levels = {
+                receive = "cross-signed-tofu";
+                send = "cross-signed-tofu";
+                share = "cross-signed-tofu";
+              };
             };
             username_template = "facebook_{userid}";
           };
