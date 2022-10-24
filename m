From: "joshvanl" <me@joshvanl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmctl: set passthru.updateScript option
Date: Mon, 24 Oct 2022 15:08:47 +0000
Message-ID: <197578.patch.ef11d56895be@nixpkgs.nixlore.dev>
In-Reply-To: <197578@nixpkgs.nixlore.dev>
References: <197578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197578/commits/ef11d56895be427c37f745f0d6ff46c7fac8e372
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set passthru.updateScript option to point to `update.sh`. This should
correctly now update cmctl automatically.

Signed-off-by: joshvanl <me@joshvanl.dev>
---
 pkgs/applications/networking/cluster/cmctl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
index 82728cc1d2a2..f81a4bdce5f2 100644
--- a/pkgs/applications/networking/cluster/cmctl/default.nix
+++ b/pkgs/applications/networking/cluster/cmctl/default.nix
@@ -33,6 +33,8 @@ buildGoModule rec {
       --zsh <($out/bin/cmctl completion zsh)
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "A CLI tool for managing cert-manager service on Kubernetes clusters";
     longDescription = ''
