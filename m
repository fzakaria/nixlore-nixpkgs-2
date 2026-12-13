From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] nftrace: enable version check
Date: Sun, 13 Dec 2026 18:40:53 +0000
Message-ID: <601965.patch.1fe000009cb6@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965/commits/1fe000009cb634a78fbf1a76b90335b160b08005
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I6eecae73ae1c8297d4d2fb304fc9d82a6a6a6964
---
 pkgs/by-name/nf/nftrace/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nf/nftrace/package.nix b/pkgs/by-name/nf/nftrace/package.nix
index 842e7e6a4b2e..be5a0af97459 100644
--- a/pkgs/by-name/nf/nftrace/package.nix
+++ b/pkgs/by-name/nf/nftrace/package.nix
@@ -24,7 +24,9 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
 
   passthru.updateScript = nix-update-script { };
 
