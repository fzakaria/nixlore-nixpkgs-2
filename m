From: "Florian Warzecha" <liketechnik@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-unit-options: document correct wantedBy default for user units
Date: Mon, 31 Oct 2022 21:42:39 +0000
Message-ID: <198839.patch.baa17fdea78d@nixpkgs.nixlore.dev>
In-Reply-To: <198839@nixpkgs.nixlore.dev>
References: <198839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198839/commits/baa17fdea78df5dca04544a550941d195c9078b0
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this commit, the documentation suggested `multi-user.target`
as `wantedBy` for all services.
Since `multi-user.target` is not available for user services,
propose a different default for those in the documentation.
---
 nixos/lib/systemd-unit-options.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 79c019217814..9c3b6c55d3be 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -89,6 +89,11 @@ in rec {
         NixOS, setting this option instead causes the equivalent
         inverse `.wants` symlink to be present,
         establishing the same desired relationship in a stateless way.
+
+        Note that for user units (`systemd.user.<name>.*`)
+        the standard way to make a unit start by default
+        at login of the user `<name>`
+        is to set this option to `[ "default.target" ]`.
       '';
     };
 
