From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint: add missing dependency to websocket-client
Date: Mon, 28 Jun 2021 03:49:29 +0000
Message-ID: <128476.patch.b809a638173f@nixpkgs.nixlore.dev>
In-Reply-To: <128476@nixpkgs.nixlore.dev>
References: <128476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128476/commits/b809a638173f5fde716c289d875edcb274c766b1
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `six` dependency was removed from the websocket-client package when
it was upgraded to 1.1.0 in 600d787b9b7bb7b82ff4515cfb01925e121ae6ca.
Since we pin a different version for octoprint, we should re-add it
here.
---
 pkgs/applications/misc/octoprint/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 0c0dae0da42e..750043d4a9e3 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -44,6 +44,7 @@ let
                   inherit version;
                   sha256 = "63509b41d158ae5b7f67eb4ad20fecbb4eee99434e73e140354dc3ff8e09716f";
                 };
+                propagatedBuildInputs = [ self.six ];
               }
             );
           }
