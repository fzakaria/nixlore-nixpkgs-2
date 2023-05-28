From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/public-inbox: don't set RootDirectory=
Date: Sun, 28 May 2023 16:04:14 +0000
Message-ID: <234641.patch.948e1ca5ad48@nixpkgs.nixlore.dev>
In-Reply-To: <234641@nixpkgs.nixlore.dev>
References: <234641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234641/commits/948e1ca5ad4807abb5c0c0c36e021e03a1f8c26b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this is redundant with TemporaryFileSystem=/.
---
 nixos/modules/services/mail/public-inbox.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
index 9cd6726e6cb2..4875a20d8775 100644
--- a/nixos/modules/services/mail/public-inbox.nix
+++ b/nixos/modules/services/mail/public-inbox.nix
@@ -109,7 +109,6 @@ let
       SystemCallArchitectures = "native";
 
       # The following options are redundant when confinement is enabled
-      RootDirectory = "/var/empty";
       TemporaryFileSystem = "/";
       PrivateMounts = true;
       MountAPIVFS = true;
