From: "grindhold" <grindhold@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: check nixos-container names for underscores
Date: Tue, 04 Apr 2023 14:48:44 +0000
Message-ID: <224666.patch.108a6f181afc@nixpkgs.nixlore.dev>
In-Reply-To: <224666@nixpkgs.nixlore.dev>
References: <224666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224666/commits/108a6f181afc629d95c18543adc2a4c9d71a55f1
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 669981da5974..2dff65d47bbe 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -509,6 +509,12 @@ in
                                 for details).
                               '';
                             }
+                            {
+                              assertion = !lib.strings.hasInfix "_" name;
+                              message = ''
+                                Names containing underscores are not allowed in nixos-containers. Please rename the container '${name}'
+                              '';
+                            }
                           ];
                         };
                       };
